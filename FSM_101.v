module fsm_101(input clk, 
               rst,
               in,
               en,
               output reg f);

  wire gclk;
  assign gclk = en & clk;

  parameter S0 = 2'b00,
            S1 = 2'b01,
            S2 = 2'b10;

  reg [1:0] prs;
  reg [1:0] nxs;

  always @(posedge clk or posedge rst)
    begin
      if(rst)
        prs <= S0;
      else if(en)
        prs <= nxs;
    end

  always@(*)
    begin
      nxs = prs;
      f = 1'b0;

      case(prs)
        S0:
          begin
            if(in)
              nxs = S1;
            else
              nxs = S0;
          end
        S1:
          begin
            if(in)
              nxs = S1;
            else
              nxs = S2;
          end
        S2:
          begin
            if(in)
              begin
              nxs = S1;
              f = 1'b1;
              end
            else
              nxs = S0;
          end

        default:
          begin
          nxs = S0;
          f = 1'b0;
          end
      endcase
        end
endmodule
        
          
  
