/*========================================
				SEQUENCE 1101
==========================================
Description:
This Moore FSM detects the overlapping
sequence 1101, assuming the input stream
arrives LSB first.

Design Engineer:
Servantes,Jenelyn

Date: 
31 Mar 2026
===========================================*/
module sequence_101(in,out,state,rst,clk);
//ports
input in;
input rst;
input clk;
output reg out;
output reg [3:0]state;

//state aassignment
localparam [3:0] s0  = 3'b000;
localparam [3:0] s1 = 3'b001;
localparam [3:0] s2 = 3'b010;
localparam [3:0] s3  = 3'b011;
localparam [3:0] s4  = 3'b100;
reg [3:0] pre;
reg [3:0] nxt;




//input block
always@(in,pre)begin
case(pre)
s0: nxt = in? s1:s0;
s1: nxt = in? s2:s0;
s2: nxt = in? s2:s3;
s3: nxt = in? s4:s2;
s4: nxt = in? s1:s0;
default: nxt = s0;
endcase
end

//sequential block
always @(posedge clk, negedge rst)begin
if(!rst) pre <= s0;
else     pre <= nxt;
end

//output block
always@ (pre)begin
case(pre)
s0: begin out=0;
          state = s0;
    end
s1: begin out=0;
          state = s1;
    end
s2: begin out=0;
          state = s2;
    end
s3: begin out=0;
          state = s3;			 
    end
s4: begin out=1;
          state = s4;
	 end
default:  begin out=0;
                state = s0;
     end
endcase
end

endmodule 