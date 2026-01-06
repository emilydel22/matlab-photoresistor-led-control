# MATLAB Photoresistor–LED Control System

![MATLAB](https://img.shields.io/badge/MATLAB-R2023b-blue)
![Signal Processing](https://img.shields.io/badge/Focus-Signal%20Processing-orange)
![Status](https://img.shields.io/badge/status-complete-brightgreen)

## Overview
This project investigates the relationship between a photoresistor (LDR) voltage
response and manual LED control using MATLAB. The system records light-dependent
voltage changes and correlates them with LED ON/OFF states to demonstrate basic
sensor behavior and signal interpretation.

## Files
- `DelgadoGonzalez_Emily_BME4503C_Assignment3.m` — main MATLAB analysis script  
- `ldr_led_plot.png` — photoresistor voltage vs. time  
- `ldr_led_manual_plot.png` — voltage response with manual LED toggling  
- `ldr_led_manual_reference_style.png` — reference-style visualization  
- `Circuit.jpg` — circuit implementation image

## Tools
- MATLAB (data analysis & visualization)
- Photoresistor (LDR)
- LED
- Arduino / data acquisition hardware
- Breadboard and resistive components

## Methods
1. Acquisition of photoresistor voltage data over time  
2. Manual LED state control (ON/OFF)  
3. Dual-axis plotting of voltage and LED state  
4. Identification of voltage response corresponding to LED transitions  

## Results
### Photoresistor Response
[![LDR Plot](ldr_led_plot.png)](ldr_led_plot.png)

### Manual LED Control
[![Manual LED Plot](ldr_led_manual_plot.png)](ldr_led_manual_plot.png)

### Reference-Style Visualization
[![Reference Style](ldr_led_manual_reference_style.png)](ldr_led_manual_reference_style.png)

## Hardware Setup
[![Circuit](Circuit.jpg)](Circuit.jpg)



