# FPGA & Verilog Projects – Quartus Prime (DE1-SoC)

## Overview
This repository contains my beyond-syllabus FPGA and digital design projects developed using **Quartus Prime** and the **DE1-SoC development board**.  
The work includes Verilog RTL modules, FPGA implementations, lab experiments, and practical hardware testing.

## Tools Used
- **Intel Quartus Prime Lite**
- **DE1-SoC FPGA Board**
- **System Verilog / Verilog HDL**
- **Basic digital components: switches, LEDs, 7-segment**

# 4-Bit Adder – Verilog & FPGA (Quartus Prime)

## 📌 Objective
To design and implement a **4-bit binary adder** using Verilog HDL and deploy it on the **DE1-SoC FPGA board** using Quartus Prime.

## 🛠 Tools & Hardware Used
- Intel **Quartus Prime Lite**
- **DE1-SoC** FPGA board
- Verilog HDL
- On-board **Switches (SW0–SW7)** and **LEDs (LEDR0–LEDR7)**

---
 Project Structure
## Repository Structure
adder/
├─ src/
│ ├─ adder.v ← 4-bit adder RTL code
│ └─ top.v ← top module mapping to FPGA pins
├─ constraints/
│ └─ DE1-SoC.qsf ← pin assignment file
├─ docs/
│ └─ lab-report.pdf ← experiment observations (optional)
└─ images/
└─ output-leds.png ← board output photo

---

## 🧩 Verilog Files Description
### **adder.v**
Implements 4-bit addition:
- Input: `A[3:0]`, `B[3:0]`
- Output: `SUM[3:0]`, `CARRY`

### **top.v**
- Connects switches → input A & B  
- Connects LEDs → sum output  
- Includes mapping for DE1-SoC pins  

---

## ▶️ Steps to Run on Quartus Prime

### **1️⃣ Create a New Project**
- Quartus → File → New Project Wizard  
- Project folder: `adder/`
- Add RTL files from `src/`

### **2️⃣ Add Pin Assignments**
- Go to **Assignments → Import Assignments**  
- Select `DE1-SoC.qsf` from `constraints/`

### **3️⃣ Compile**
- Processing → Start Compilation

### **4️⃣ Program FPGA**
- Tools → Programmer  
- Select `.sof` file  
- Click **Start**

---

## 🔌 Switch & LED Connections
| Function | Input | FPGA Pin |
|---------|--------|----------|
| A[3:0]  | SW0–SW3 | from .qsf |
| B[3:0]  | SW4–SW7 | from .qsf |
| SUM[0–3] | LEDR0–LEDR3 | from .qsf |
| CARRY | LEDR4 | from .qsf |

*(Pins depend on your actual .qsf file.)*

---

## 📊 Expected Output
- Use switches to set values of A and B  
- SUM will be shown on LEDs  
- CARRY LED lights when sum > 15  

Example:  
A = 0101 (5)  
B = 0011 (3)  
SUM = 1000 (8)  

---

## 📘 What I Learned
- Writing Verilog RTL for arithmetic circuits  
- Using Quartus Prime project flow  
- Mapping FPGA switches & LEDs  
- Understanding carry logic  
- Testing hardware on DE1-SoC  

---




