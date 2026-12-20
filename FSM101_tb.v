`timescale 100ns/1ps

module tb();

  reg clk,rst,en,in;
  wire out;

  fsm_101 DUT(.clk(clk), .rst(rst), .en(en), .in(in), .f(out));

  initial
    begin
      clk = 0;
      forever #5 clk = ~clk;
    end

  initial
  begin
    rst = 1;
    in = 0;
    en = 0;
    #20;
    rst = 0;
    en = 1;
    #5
    @(posedge clk)
    in = 1;

    @(posedge clk)
    in = 0;

    @(posedge clk)
    in = 1;

    @(posedge clk)
    in = 0;

    @(posedge clk)
    in = 1;

    @(posedge clk)
    enable = 0;

    @(posedge clk)
    in = 1;
    @(posedge clk)
    in = 0;

    @(posedge clk)
    in = 1;

     @(posedge clk)
    enable = 1;

    @(posedge clk)
    in = 1;
    
    @(posedge clk)
    in = 0;

    @(posedge clk)
    in = 1;
    
    #20;
    
    $finish
  end
endmodule
