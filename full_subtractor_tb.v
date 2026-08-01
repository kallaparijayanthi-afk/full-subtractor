`timescale 1ns/1ps

module full_subtractor_tb;

reg A, B, Bin;
wire Difference, Borrow;

full_subtractor uut (
    .A(A),
    .B(B),
    .Bin(Bin),
    .Difference(Difference),
    .Borrow(Borrow)
);

initial begin
    $display("A B Bin | Difference Borrow");
    $display("---------------------------");

    {A, B, Bin} = 3'b000; #10;
    $display("%b %b  %b  |     %b         %b", A, B, Bin, Difference, Borrow);

    {A, B, Bin} = 3'b001; #10;
    $display("%b %b  %b  |     %b         %b", A, B, Bin, Difference, Borrow);

    {A, B, Bin} = 3'b010; #10;
    $display("%b %b  %b  |     %b         %b", A, B, Bin, Difference, Borrow);

    {A, B, Bin} = 3'b011; #10;
    $display("%b %b  %b  |     %b         %b", A, B, Bin, Difference, Borrow);

    {A, B, Bin} = 3'b100; #10;
    $display("%b %b  %b  |     %b         %b", A, B, Bin, Difference, Borrow);

    {A, B, Bin} = 3'b101; #10;
    $display("%b %b  %b  |     %b         %b", A, B, Bin, Difference, Borrow);

    {A, B, Bin} = 3'b110; #10;
    $display("%b %b  %b  |     %b         %b", A, B, Bin, Difference, Borrow);

    {A, B, Bin} = 3'b111; #10;
    $display("%b %b  %b  |     %b         %b", A, B, Bin, Difference, Borrow);

    $finish;
end

endmodule
