`timescale 1ns / 1ps

module and_gate_tb;
    reg a, b;
    wire y;

    // Instantiate the Unit Under Test (UUT)
    and_gate uut (
        .a(a),
        .b(b),
        .y(y)
    );

    initial begin
        // Dump waveforms for GTKWave
        $dumpfile("and_gate.vcd");
        $dumpvars(0, and_gate_tb);

        // Monitor changes in terminal
        $monitor("Time=%0t | a=%b b=%b | y=%b", $time, a, b, y);

        // Apply all test vectors
        a = 0; b = 0; #10;
        a = 0; b = 1; #10;
        a = 1; b = 0; #10;
        a = 1; b = 1; #10;

        $finish;
    end
endmodule
