%% BME4503C_HW3_Manual.m
% Manual LED control (1=ON, 0=OFF, q=quit) with:
% - short high baseline
% - brief auto OFF ramp to start with a decreasing line
% - strong dips/peaks using burst sampling per keypress

clear; close all; clc;

% --- Connect (hardcode if auto-detect fails) ---
% a = arduino('/dev/cu.usbmodem1101','Leonardo');
a = arduino();

% Pins (5 V supply on board)
pResistor = 'A0';    % LDR node (LDR->+5 V, 10k->GND)
ledPin    = 'D9';    % LED + 220 Ω

% ----- Logging -----
t = []; v = []; s = [];          % time, voltage, LED state
t0 = tic;

% ----- Helpers -----
function val = readBurstStat(a, pin, Hz, sec, mode)
    % Take a short burst and return min/median/max for stability
    N = max(1, round(Hz*sec));
    dt = 1/Hz;
    buf = zeros(1,N);
    for i = 1:N
        pause(dt);
        buf(i) = readVoltage(a, pin);
    end
    switch lower(mode)
        case 'min',   val = min(buf);
        case 'max',   val = max(buf);
        otherwise,    val = median(buf);
    end
end

% ===== 1) Short high baseline (LED ON) =====
writeDigitalPin(a, ledPin, 1);     % start ON (high)
pause(0.25);
t(end+1) = toc(t0);
v(end+1) = readBurstStat(a, pResistor, 50, 0.3, 'median');
s(end+1) = 1;

% ===== 2) Auto OFF ramp (2 s) to create the initial decreasing line =====
writeDigitalPin(a, ledPin, 0);
tRampStart = toc(t0);
rampSec = 2.0; Hz = 20; N = round(Hz*rampSec);
for i = 1:N
    pause(1/Hz);
    t(end+1) = toc(t0);
    v(end+1) = readVoltage(a, pResistor);  % continuous samples = sloped line
    s(end+1) = 0;
end

% ===== 3) Manual loop — ONE point per keypress with strong dip/peak =====
fprintf('--- Manual LED Controller ---\n1 = ON, 0 = OFF, q = quit\n');
while true
    u = input('Enter LED state (1/0/q): ','s');
    if strcmpi(u,'q'), break; end

    if strcmp(u,'1')         % LED ON → use MIN of burst (strong dip)
        writeDigitalPin(a, ledPin, 1);
        pause(0.25);
        t(end+1) = toc(t0);
        v(end+1) = readBurstStat(a, pResistor, 50, 0.5, 'min');
        s(end+1) = 1;
    elseif strcmp(u,'0')     % LED OFF → use MAX of burst (clear rise)
        writeDigitalPin(a, ledPin, 0);
        pause(0.25);
        t(end+1) = toc(t0);
        v(end+1) = readBurstStat(a, pResistor, 50, 0.5, 'max');
        s(end+1) = 0;
    else
        disp('Use 1, 0, or q.'); 
    end
end

writeDigitalPin(a, ledPin, 0); % safety

%% ===== Plot (reference style) =====
tDisp = t - t(1) + 4;  % start axis near 4 s like the example

figure('Color','w');

% Blue LDR voltage (left)
yyaxis left
plot(tDisp, v, 'b-o', 'LineWidth',1.6, 'MarkerSize',4); hold on
ylabel('Photoresistor Voltage (V)'); grid on
yl = [min(v) max(v)]; pad = max(0.02, 0.15*(yl(2)-yl(1)+eps));
ylim([yl(1)-pad, yl(2)+pad]);

% Red LED state (right)
yyaxis right
stairs(tDisp, double(s), 'r-', 'LineWidth',1.4); hold on
ylabel('LED State (0=OFF, 1=ON)'); ylim([-0.1 1.1]);

% Red vertical lines at each toggle (after ramp)
yyaxis left
chg = find([false diff(s)~=0]);
for i = 1:numel(chg)
    xline(tDisp(chg(i)), 'r-', 'LineWidth',1.0, 'Alpha', 0.25);
end

xlabel('Time (s)');
title('Photoresistor Voltage vs Time with Manual LED Control');
legend({'LDR Voltage','LED State'}, 'Location','best');
xlim([4, max(tDisp)+0.2]); box on
