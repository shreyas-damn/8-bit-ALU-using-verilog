`timescale 1ns/1ps
module ALU8(
    input [7:0] ip_a, ip_b, 
    input [3:0] op_code,
    output [7:0] out
);
endmodule
//LOGICAL UNIT
module logic_unit(
    input [7:0] a, b,
    input [2:0] op_code,
    output reg [7:0] out
);
always @(*) begin
    case(op_code)
        3'b000 : out =  ~a;
        3'b001 : out =  a & b;
        3'b010 : out =  a | b;
        3'b011 : out =  a ^ b;
        3'b100 : out =  ~(a & b);
        3'b101 : out =  ~(a | b);
        3'b110 : out =  ~(a ^ b);
        3'b111 : out =  a;
        default : out  = a;
    endcase
    
end
endmodule

//PARALLEL ADDER FOR ADDITION/SUBTRACTION 
module fa (
    input a,b,
    input cin,
    output cout,
    output sum
);
assign sum = a ^ b ^ cin;
assign cout = (a & b) | (b & cin) | (a & cin);
endmodule


module parallel_adder( 
    input [7:0] a, b,
    input sub,
    output [7:0] sum,
    output  cout
);
wire [6:0] c;
wire [7:0] b_xor;
assign b_xor = b ^ {8{sub}};

fa f1 (a[0], b_xor[0], sub, c[0], sum[0]);
fa f2 (a[1], b_xor[1], c[0], c[1], sum[1]);
fa f3 (a[2], b_xor[2], c[1], c[2], sum[2]);
fa f4 (a[3], b_xor[3], c[2], c[3], sum[3]);
fa f5 (a[4], b_xor[4], c[3], c[4], sum[4]);
fa f6 (a[5], b_xor[5], c[4], c[5], sum[5]);
fa f7 (a[6], b_xor[6], c[5], c[6], sum[6]);
fa f8 (a[7], b_xor[7], c[6], cout, sum[7]);

endmodule