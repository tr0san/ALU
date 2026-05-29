`timescale 1ns/1ps

module alu_tb;

reg [7:0] A;
reg [7:0] B;
reg [2:0] ALU_Sel;

wire [7:0] ALU_Out;
wire CarryOut;

alu DUT (
    .A(A),
    .B(B),
    .ALU_Sel(ALU_Sel),
    .ALU_Out(ALU_Out),
    .CarryOut(CarryOut)
);

initial begin

    $dumpfile("alu_waveform.vcd");
    $dumpvars(0, alu_tb);

    // Test Case 1 : Addition
    A = 8'd20;
    B = 8'd10;
    ALU_Sel = 3'b000;
    #10;

    // Test Case 2 : Subtraction
    ALU_Sel = 3'b001;
    #10;

    // Test Case 3 : AND
    ALU_Sel = 3'b010;
    #10;

    // Test Case 4 : OR
    ALU_Sel = 3'b011;
    #10;

    // Test Case 5 : XOR
    ALU_Sel = 3'b100;
    #10;

    // Test Case 6 : NOT
    ALU_Sel = 3'b101;
    #10;

    // Test Case 7 : Left Shift
    ALU_Sel = 3'b110;
    #10;

    // Test Case 8 : Right Shift
    ALU_Sel = 3'b111;
    #10;

    // Test Case 9 : Addition with Carry
    A = 8'd250;
    B = 8'd10;
    ALU_Sel = 3'b000;
    #10;

    $finish;
end

initial begin
    $monitor("Time=%0t A=%d B=%d Sel=%b Out=%d Carry=%b",
             $time, A, B, ALU_Sel, ALU_Out, CarryOut);
end

endmodule
