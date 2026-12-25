# Digital Controller using Verilog HDL

## 1. Introduction

The Digital Controller is designed using Verilog HDL. It controls the output based on four inputs: Reset, Enable, Input A and Input B.

The project is developed as part of the VLSI Design Internship.

## 2. Objective

To design a digital controller and verify its operation using a truth table, Verilog code and testbench simulation.

## 3. Inputs and Outputs

**Inputs:**
- clk – Clock signal
- reset – Reset signal
- enable – Enable signal
- input_a – First input
- input_b – Second input

**Output:**
- output_y – Controller output

## 4. Logic Equation

output_y(next) = ~reset & enable & input_a & input_b

## 5. Working Principle

1. The controller operates on the positive edge of the clock.
2. When reset is 1, the output becomes 0.
3. When reset is 0, the controller checks the enable and input signals.
4. When enable, input_a and input_b are all 1, the output becomes 1.
5. For all other binary input combinations, the output becomes 0.

## 6. Clock and Reset Assumptions

- Clock is positive-edge triggered.
- Reset is active-high.
- Reset is synchronous.
- Reset has priority over other inputs.
- The output updates only at the rising edge of the clock.
- The testbench clock period is 10 ns.

## 7. Truth Table

The controller has 16 possible input combinations. Only one combination produces output 1.

## 8. Tools Required

- Verilog HDL
- VS Code
- Icarus Verilog
- GTKWave

## 9. Simulation

The testbench checks all 16 input combinations and additional validation cases.

## 10. Applications

- Digital control systems
- Basic control logic
- VLSI design learning
- Digital circuit verification

## 11. Conclusion

The digital controller was successfully specified using Verilog HDL. Its operation is verified through a truth table and testbench. The output becomes HIGH only when reset is inactive and enable, input_a and input_b are HIGH.