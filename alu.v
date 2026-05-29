module alu (
    input [7:0] A,
    input [7:0] B,
    input [2:0] ALU_Sel,
    output reg [7:0] ALU_Out,
    output reg CarryOut
);

reg [8:0] temp;

always @(*) begin
    CarryOut = 1'b0;
    temp = 9'b0;

    case(ALU_Sel)

        // Addition
        3'b000: begin
            temp = A + B;
            ALU_Out = temp[7:0];
            CarryOut = temp[8];
        end

        // Subtraction
        3'b001: begin
            ALU_Out = A - B;
        end

        // AND
        3'b010: begin
            ALU_Out = A & B;
        end

        // OR
        3'b011: begin
            ALU_Out = A | B;
        end

        // XOR
        3'b100: begin
            ALU_Out = A ^ B;
        end

        // NOT
        3'b101: begin
            ALU_Out = ~A;
        end

        // Left Shift
        3'b110: begin
            ALU_Out = A << 1;
        end

        // Right Shift
        3'b111: begin
            ALU_Out = A >> 1;
        end

        default: begin
            ALU_Out = 8'b0;
            CarryOut = 1'b0;
        end
    endcase
end

endmodule
