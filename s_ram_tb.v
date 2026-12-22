module sram_tb ();
reg clk,rst_n,wr_rd_en;
reg [3:0] addr_in;
reg [7:0] data_in;
wire [7:0] data_out;

sram dut (
    .clk      (clk),
    .rst_n    (rst_n),
    .wr_rd_en (wr_rd_en),
    .addr_in  (addr_in),
    .data_in  (data_in),
    .data_out (data_out)
);
always #5 clk = ~clk;

task initilize; begin
{clk,wr_rd_en,addr_in,data_in} = 0; 
end 
endtask 

task reset; begin 
@(negedge clk)
rst_n = 1'b0;
repeat (2) @(negedge clk);
rst_n = 1'b1;
end
endtask 

task write (input [3:0] addr, input [7:0] data); begin 
@(negedge clk)
wr_rd_en = 1'b1;
addr_in = addr;
data_in = data;
end 
endtask 

task read (input [3:0] addr); begin
@(negedge clk)
wr_rd_en = 1'b0;
addr_in = addr; 
end 
endtask

reg[4:0]i;
reg[7:0] data_input;
initial begin 
	initilize;
	reset;
	begin 

for(i=0; i<16; i=i+1) begin
data_input = $random;
write(i,data_input); 
end 

for (i=0; i<16; i=i+1) begin 
read(i);
end 
reset;
end 
#100 $finish;
end
endmodule 
