module sram(input clk,rst_n,wr_rd_en, // wr_rd_en = 1 -> write operation
input [3:0] addr_in,                 //  wr_rd_en = 0 -> read operation
input [7:0] data_in,
output reg [7:0] data_out);

reg [7:0] mem [15:0];
reg [4:0]i;

always@(posedge clk or negedge rst_n) begin 
	if(!rst_n) begin
data_out <= 8'b0;
for (i=0; i<16; i=i+1)begin 
mem[i] <= 8'b0;
end 
end 

else begin

if(wr_rd_en ==1'b1) mem [addr_in] <= data_in;
else 
data_out <= mem [addr_in]; 
end 
end 
endmodule 
