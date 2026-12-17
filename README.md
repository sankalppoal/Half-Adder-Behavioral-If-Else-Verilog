# Half Adder Using Behavioral Modeling (If-Else)

## 1. Objective

To design and simulate a Half Adder using behavioral
modeling with if-else statements in Verilog HDL.

## 2. Design Description

A Half Adder is a combinational circuit that performs
the addition of two single-bit binary inputs and
generates Sum and Carry outputs.

In this implementation, behavioral modeling is used
to describe the circuit using an always block and
conditional if-else statements.

The outputs are updated whenever the inputs change.

## 3. Input and Output Signals

| Signal | Direction | Width | Description |
|--------|-----------|-------|-------------|
| a | Input | 1 bit | First operand |
| b | Input | 1 bit | Second operand |
| sum | Output | 1 bit | Addition result |
| carry | Output | 1 bit | Carry output |

## 4. Boolean Expressions

- Sum = a XOR b
- Carry = a AND b

## 5. Truth Table

| a | b | sum | carry |
|---|---|-----|-------|
| 0 | 0 | 0 | 0 |
| 0 | 1 | 1 | 0 |
| 1 | 0 | 1 | 0 |
| 1 | 1 | 0 | 1 |

## 6. RTL Design

```verilog
module hab1(a,b,sum,carry);

input a,b;
output reg sum,carry;

always @(*)
begin
    if (a ^ b)
        sum = 1;
    else
        sum = 0;

    if (a & b)
        carry = 1;
    else
        carry = 0;
end

endmodule
```

[View RTL Code](hab1.v)

## 7. Testbench

The testbench applies all four possible binary
input combinations to verify the functionality
of the Half Adder.

A delay of 10 time units is provided between
successive input combinations.

[View Testbench Code](hab1tb.v)

## 8. RTL Schematic

![RTL Schematic](habehavioural3.png)

The RTL schematic shows the XOR and AND logic
generated from the behavioral description.

## 9. Simulation Waveform

![Simulation Waveform](habehavioural4.png)

## 10. Verification Results

| Test Case | a | b | sum | carry | Status |
|-----------|---|---|-----|-------|--------|
| TC_01 | 0 | 0 | 0 | 0 | PASS |
| TC_02 | 0 | 1 | 1 | 0 | PASS |
| TC_03 | 1 | 0 | 1 | 0 | PASS |
| TC_04 | 1 | 1 | 0 | 1 | PASS |

All four binary input combinations were checked
against the expected truth table.

## 11. Modeling Style Comparison

| Modeling Style | Implementation |
|----------------|----------------|
| Dataflow | Continuous assignment statements |
| Structural | Gate-level primitives |
| Behavioral | Always block and if-else statements |

## 12. Tools and Technologies

- Verilog HDL
- Quartus Prime
- Icarus Verilog
- Behavioral Modeling

## 13. Key Learning Outcomes

- Behavioral modeling in Verilog
- Conditional if-else statements
- Combinational always blocks
- Blocking assignments
- Prevention of unintended latch inference
- Testbench development
- Simulation waveform analysis

## Author

Sankalp Poal

M.Tech – VLSI

COEP Technological University, Pune
