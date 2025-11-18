module top ( 
input [3:0] A, 
input [3:0] B, 
output [4:0] SUM 
); 
adder4_ip u1 ( 
.dataa(A), 
.datab(B), 
.result(SUM) 
); 
endmodule 