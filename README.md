# Synchronous Digital Controller using Verilog HDL

## 1. Project Overview

This project implements a synchronous digital controller using Verilog
HDL. The controller evaluates the logical conditions of two input
signals (`a` and `b`) along with an enable signal. A synchronous
active-high reset clears the registered output.

The design is based on the following Boolean expression:

    expected_output = (~reset) & input_a & input_b & enable

The output is updated only on the positive edge of the clock. This
project also includes a complete 16-case truth table and a data
dictionary for verification.

## 2. Design Objective

- Design a single-bit synchronous digital controller.
- Implement AND logic using two inputs and an enable signal.
- Implement synchronous active-high reset.
- Update the output on the rising edge of the clock.
- Verify all possible input combinations using a truth table.

## 3. Boolean Expression

``` text
Q(next) = (~reset) & a & b & enable
```

Where `Q(next)` represents the value assigned to the output at the next
rising clock edge.

## 4. Verilog Source Code

``` verilog
module counter(
    input clk,
    input reset,
    input a,
    input b,
    input enable,
    output reg expected_output
);

always @(posedge clk)
begin
    if (reset)
        expected_output <= 1'b0;
    else
        expected_output <= a & b & enable;
end

endmodule
```

## 5. Working Principle

The controller operates as follows:

1.  On every positive edge of `clk`, the reset signal is checked.
2.  If `reset` is HIGH, the output is assigned logic LOW.
3.  If `reset` is LOW, the controller evaluates `a & b & enable`.
4.  The output becomes HIGH only when `a`, `b`, and `enable` are all
    HIGH.
5.  Between rising clock edges, the output retains its previous value.

The reset is synchronous, meaning it affects the output only at the
rising clock edge. Non-blocking assignments (`<=`) are used for
sequential logic.

## 6. Block Diagram

``` mermaid
flowchart LR
    A[a] --> AND[AND Gate]
    B[b] --> AND
    E[enable] --> AND
    AND --> MUX[Reset Selection]
    R[reset] --> MUX
    Z[Logic 0] --> MUX
    MUX --> D[D Flip-Flop]
    C[clk] --> D
    D --> Q[expected_output]
```

The reset selection block chooses logic zero when reset is active and
the AND result otherwise. The flip-flop registers the selected value.

## 7. Truth Table

The following table contains all 16 possible combinations of the four
control inputs. The expected output represents the registered value
after the rising clock edge.

| case_id | reset | enable | input_a | input_b | expected_output |
|:--------|------:|-------:|--------:|--------:|----------------:|
| T01     |     0 |      0 |       0 |       0 |               0 |
| T02     |     0 |      0 |       0 |       1 |               0 |
| T03     |     0 |      0 |       1 |       0 |               0 |
| T04     |     0 |      0 |       1 |       1 |               0 |
| T05     |     0 |      1 |       0 |       0 |               0 |
| T06     |     0 |      1 |       0 |       1 |               0 |
| T07     |     0 |      1 |       1 |       0 |               0 |
| T08     |     0 |      1 |       1 |       1 |               1 |
| T09     |     1 |      0 |       0 |       0 |               0 |
| T10     |     1 |      0 |       0 |       1 |               0 |
| T11     |     1 |      0 |       1 |       0 |               0 |
| T12     |     1 |      0 |       1 |       1 |               0 |
| T13     |     1 |      1 |       0 |       0 |               0 |
| T14     |     1 |      1 |       0 |       1 |               0 |
| T15     |     1 |      1 |       1 |       0 |               0 |
| T16     |     1 |      1 |       1 |       1 |               0 |

Only test case **T08** produces a logic HIGH output. All other
combinations produce logic LOW after the clock edge.

## 8. Data Dictionary

The verification dataset uses the following fields:

| field           | example | meaning_or_unit                           |
|:----------------|:--------|:------------------------------------------|
| case_id         | T01     | Synthetic identifier; preserve as text    |
| reset           | 0       | Reset; fictional practice value           |
| enable          | 0       | Enable; fictional practice value          |
| input_a         | 0       | Input a; fictional practice value         |
| input_b         | 0       | Input b; fictional practice value         |
| expected_output | 0       | Expected output; fictional practice value |

All control signals and expected outputs are single-bit binary values.
The case identifier is stored as text.

## 9. Test Case Coverage

| Condition                | Number of cases |
|--------------------------|----------------:|
| Total input combinations |              16 |
| Reset active             |               8 |
| Reset inactive           |               8 |
| Enable active            |               8 |
| Expected output HIGH     |               1 |
| Expected output LOW      |              15 |

The dataset provides exhaustive coverage of all possible binary
combinations of the four inputs.

## 10. Project Files

``` text
Controller/
├── README.md
├── counter.v
├── practice-data.csv
├── data-dictionary.csv
└── counter_tb.v

```

The Verilog source code is included in this README. If saved separately,
add the corresponding `.v` file to the repository.

- `practice-data.csv`: Contains all 16 input combinations and their
  expected outputs.
- `data-dictionary.csv`: Defines the fields used in the verification
  dataset.

## 11. Verification Procedure

1.  Apply each input combination from `practice-data.csv`.
2.  Generate a rising clock edge.
3.  Observe `expected_output` after the non-blocking assignment has
    taken effect.
4.  Compare the registered output against the expected value in the CSV
    file.
5.  Repeat for all 16 test cases.

## 12. Applications

- Enable-controlled digital logic.
- Synchronous control circuits.
- Basic RTL design and verification practice.
- Boolean logic implementation using sequential Verilog.
- FPGA and ASIC digital design learning.

## 13. Tools and Technologies

- Verilog HDL
- RTL Design
- Digital Logic Design
- CSV-based test vectors

## 14. Conclusion

This project demonstrates the implementation of a synchronous digital
controller using Verilog HDL. It combines Boolean logic, enable control,
synchronous reset, and clock-based output registration. The complete
truth table provides a foundation for functional verification.

**Note:** The module is named `counter` in the supplied source code, but
its functionality is a synchronous digital controller rather than a
counter.
