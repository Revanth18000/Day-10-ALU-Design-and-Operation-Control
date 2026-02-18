module alu_tb;

reg [7:0] a;
reg [7:0] b;
reg [1:0] sel;
wire [7:0] result;

alu uut (
    .a(a),
    .b(b),
    .sel(sel),
    .result(result)
);

initial begin
    a = 8'd10;
    b = 8'd5;

    sel = 2'b00; #10;   // ADD → 15
    sel = 2'b01; #10;   // SUB → 5
    sel = 2'b10; #10;   // AND
    sel = 2'b11; #10;   // OR

    #20 $finish;
end

endmodule
