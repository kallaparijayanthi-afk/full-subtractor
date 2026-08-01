# Full Subtractor using Verilog

A **Full Subtractor** is a combinational logic circuit that subtracts two binary bits along with a borrow input (`Bin`). It produces:

- **Difference**
- **Borrow Out**

## Features

- Verilog HDL implementation
- Complete testbench
- Truth table documentation
- Compatible with Icarus Verilog, ModelSim, Vivado, and Quartus

## Project Structure

```
full-subtractor/
├── src/
├── testbench/
├── docs/
├── README.md
├── LICENSE
└── .gitignore
```

## Inputs

- `A` – Minuend
- `B` – Subtrahend
- `Bin` – Borrow In

## Outputs

- `Difference`
- `Borrow`

## Logic Equations

```
Difference = A ⊕ B ⊕ Bin

Borrow = A'B + (A ⊕ B)'Bin
```

## Truth Table

| A | B | Bin | Difference | Borrow |
|---|---|-----|------------|--------|
|0|0|0|0|0|
|0|0|1|1|1|
|0|1|0|1|1|
|0|1|1|0|1|
|1|0|0|1|0|
|1|0|1|0|0|
|1|1|0|0|0|
|1|1|1|1|1|

## Simulation

Compile:

```bash
iverilog -o full_subtractor src/full_subtractor.v testbench/full_subtractor_tb.v
```

Run:

```bash
vvp full_subtractor
```

## Expected Output

```
A B Bin | Difference Borrow
---------------------------
0 0 0 | 0 0
0 0 1 | 1 1
0 1 0 | 1 1
0 1 1 | 0 1
1 0 0 | 1 0
1 0 1 | 0 0
1 1 0 | 0 0
1 1 1 | 1 1
```

## Future Improvements

- 4-bit Ripple Borrow Subtractor
- 8-bit Binary Subtractor
- ALU Integration
- FPGA Implementation
- GTKWave waveform screenshots

## Author

G.USHA
