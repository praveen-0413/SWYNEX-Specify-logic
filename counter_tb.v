`timescale 1ns/1ps

module counter_tb;

    reg clk;
    reg reset;
    reg a;
    reg b;
    reg enable;
    reg expected;
    integer i;

    wire expected_output;

       counter dut (
        .clk(clk),
        .reset(reset),
        .a(a),
        .b(b),
        .enable(enable),
        .expected_output(expected_output)
    );

       initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        $dumpfile("counter.vcd");
        $dumpvars(0, counter_tb);

        // Start with reset active
        reset = 1;
        a = 0;
        b = 0;
        enable = 0;
        @(posedge clk);
        #1;

               for (i = 0; i < 16; i = i + 1) begin
            @(negedge clk);
            {reset, enable, a, b} = i;
            expected = (~reset) & a & b & enable;

            // The output updates only at the rising edge
            @(posedge clk);
            #1;

            if (expected_output !== expected)
                $display("FAIL: reset=%b enable=%b a=%b b=%b expected=%b actual=%b",
                         reset, enable, a, b, expected, expected_output);
            else
                $display("PASS: reset=%b enable=%b a=%b b=%b output=%b",
                         reset, enable, a, b, expected_output);
        end

        $finish;
    end

endmodule
