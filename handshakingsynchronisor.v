`timescale 1ns / 1ps

module two_flop_sync (
input  in,
input clk,
output reg  out 
);
reg dat_1;
always@( posedge clk)begin
dat_1<=in;
out<=dat_1;
end
endmodule
///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
                                  ///// ^^^^^^^^^^^^______________^^^^^^^^^^^^^^^^


module handshaking_pulse_synchronisor(
 input dta_in,
 input clk,
 input clk1,
 output wire out,
 output wire busy, 
 input  reset1
 
    );
    
    reg dat_0,dat_1,dat_2,dat_3,ack;
    wire reset2,lut1;
    reg a1,a2,a3;
    
     
  
    always@(*)begin
    if(ack)begin
     a1=1'b0;
     end else begin
     a1=dat_0;
     end
    end
    
        always@(*)begin
    if(dta_in)begin
     a2=1'b1;
     end else begin
     a2=a1;
     end
    end
    
    always@(posedge clk,posedge reset1)begin
    if(reset1) begin
    dat_0<=1'b0;
    end else begin
    dat_0<=a2;
    end
    end 
    
    assign lut1=dat_0&1'b1;
     always@(posedge clk1,posedge reset2)begin
     if(reset2) begin
     dat_1<=1'b0;
     dat_2<=1'b0;
     dat_3<=1'b0;
    end else begin
     
    dat_1<=lut1;
    dat_2<=dat_1;
    dat_3<=dat_2;
    end
    end
    assign out = dat_3^dat_2;
    
    two_flop_sync rese_syncv(.in(reset1),.clk(clk1),.out(reset2));
     
    always@(posedge clk,posedge reset1)begin
    if(reset1) begin
     a3<=1'b0;
    ack<=1'b0;
    end else begin
    a3<=dat_2;
    ack<=a3;
    end
    end
    assign busy=dat_0^ack;
    
    
endmodule
