//testbench for seq_101
module testbench;
//tb signals
reg in;
reg rst;
reg clk;
wire out;
wire [1:0] state;

//instantiate seq_101
sequence_110 dut(
.in(in),
.out(out),
.state(state),
.rst(rst),
.clk(clk)
);

//apply stimuli
initial clk = 0;
always #1 clk = ~clk;

initial begin
rst = 0;
 repeat(3) @(negedge clk);
rst = 1;
in = 0; @(negedge clk); 
in = 1; @(negedge clk); 
in = 1; @(negedge clk); 
in = 0; @(negedge clk); 
in = 1; @(negedge clk); 
in = 1;@(negedge clk); 
in = 1; @(negedge clk); 
in = 0; @(negedge clk); 
end

endmodule