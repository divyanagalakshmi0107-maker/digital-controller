
`timescale 1ns/1ps

module tb_digital_controller;

reg clk;
reg reset;
reg enable;
reg input_a;
reg input_b;

wire output_y;

integer i;
integer errors;

reg [3:0] test_data [0:15];
reg expected [0:15];

digital_controller dut (
    .clk(clk),
    .reset(reset),
    .enable(enable),
    .input_a(input_a),
    .input_b(input_b),
    .output_y(output_y)
);

// Clock generation: 10 ns period
always #5 clk = ~clk;

initial begin

    clk = 0;
    reset = 0;
    enable = 0;
    input_a = 0;
    input_b = 0;
    errors = 0;

    // Test data from practice-data.csv

    test_data[0]  = 4'b0000;
    test_data[1]  = 4'b0001;
    test_data[2]  = 4'b0010;
    test_data[3]  = 4'b0011;
    test_data[4]  = 4'b0100;
    test_data[5]  = 4'b0101;
    test_data[6]  = 4'b0110;
    test_data[7]  = 4'b0111;
    test_data[8]  = 4'b1000;
    test_data[9]  = 4'b1001;
    test_data[10] = 4'b1010;
    test_data[11] = 4'b1011;
    test_data[12] = 4'b1100;
    test_data[13] = 4'b1101;
    test_data[14] = 4'b1110;
    test_data[15] = 4'b1111;

    for (i = 0; i < 16; i = i + 1)
        expected[i] = (i == 7) ? 1'b1 : 1'b0;

    $dumpfile("digital_controller.vcd");
    $dumpvars(0, tb_digital_controller);

    $display("Digital Controller Simulation");
    $display("Reset Enable A B | Expected Observed");

    for (i = 0; i < 16; i = i + 1) begin

        @(negedge clk);

        {reset, enable, input_a, input_b}
            = test_data[i];

        @(posedge clk);
        #1;

        $display("%b     %b    %b %b |    %b        %b",
            reset, enable, input_a, input_b,
            expected[i], output_y);

        if (output_y !== expected[i])
            errors = errors + 1;
    end

    // Validation 1: Missing input
    @(negedge clk);
    reset = 0;
    enable = 1;
    input_a = 1;
    input_b = 1'bx;

    @(posedge clk);
    #1;

    $display("Missing input: Expected X, Observed %b",
             output_y);

    if (output_y !== 1'bx)
        errors = errors + 1;

    // Validation 2: Reset priority
    @(negedge clk);
    reset = 1;
    enable = 1;
    input_a = 1;
    input_b = 1;

    @(posedge clk);
    #1;

    $display("Reset priority: Expected 0, Observed %b",
             output_y);

    if (output_y !== 1'b0)
        errors = errors + 1;

    if (errors == 0)
        $display("PASS: All 18 checks completed successfully.");
    else
        $display("FAIL: %0d checks failed.", errors);

    $finish;

end

endmodule
