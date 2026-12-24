`timescale 1ns / 1ps
// ==========================================
// SWYNEX VLSI INTERNSHIP - TASK 2
// Testbench for Digital Controller
// ==========================================
module tb_digital_controller;

// Declare input registers
reg reset;
reg enable;
reg input_a;
reg input_b;

// Declare output wire
wire output_y;

// Test counters
integer pass_count;
integer fail_count;

// Connect DUT (Design Under Test)
digital_controller DUT (

.reset(reset),
.enable(enable),
.input_a(input_a),
.input_b(input_b),
.output_y(output_y)

);

// ======================================
// Task for checking normal test cases
// ======================================

task check_case;

input [7:0] case_number;
input r;
input e;
input a;
input b;
input expected;

begin

reset = r;
enable = e;
input_a = a;
input_b = b;

#10;

if (output_y === expected) begin

$display(
"PASS CASE %0d: R=%b E=%b A=%b B=%b Y=%b",
case_number, r, e, a, b, output_y
);

pass_count = pass_count + 1;

end

else begin

$display(
"FAIL CASE %0d: Expected=%b Observed=%b",
case_number, expected, output_y
);

fail_count = fail_count + 1;

end

end

endtask

// ======================================
// Main simulation
// ======================================

initial begin

pass_count = 0;
fail_count = 0;

$display("--------------------------------");
$display("SWYNEX TASK 2 DIGITAL CONTROLLER");
$display("STARTING SIMULATION");
$display("--------------------------------");

// ==================================
// TEST ALL 16 ORIGINAL DATA RECORDS
// ==================================

// Reset = 0, Enable = 0

check_case(1, 0, 0, 0, 0, 0);
check_case(2, 0, 0, 0, 1, 0);
check_case(3, 0, 0, 1, 0, 0);
check_case(4, 0, 0, 1, 1, 0);

// Reset = 0, Enable = 1

check_case(5, 0, 1, 0, 0, 0);
check_case(6, 0, 1, 0, 1, 0);
check_case(7, 0, 1, 1, 0, 0);
check_case(8, 0, 1, 1, 1, 1);

// Reset = 1, Enable = 0

check_case(9,  1, 0, 0, 0, 0);
check_case(10, 1, 0, 0, 1, 0);
check_case(11, 1, 0, 1, 0, 0);
check_case(12, 1, 0, 1, 1, 0);

// Reset = 1, Enable = 1

check_case(13, 1, 1, 0, 0, 0);
check_case(14, 1, 1, 0, 1, 0);
check_case(15, 1, 1, 1, 0, 0);
check_case(16, 1, 1, 1, 1, 0);

// ==================================
// VALIDATION TEST T01
// Normal input
// ==================================

$display("VALIDATION T01: NORMAL INPUT");

check_case(17, 0, 1, 1, 1, 1);

// ==================================
// VALIDATION TEST T02
// Missing / unknown input
// ==================================

$display("VALIDATION T02: MISSING INPUT");

reset = 0;
enable = 1;
input_a = 1'bx;
input_b = 1;

#10;

if (output_y === 1'bx) begin

$display("PASS T02: Unknown input propagated as X");
pass_count = pass_count + 1;

end

else begin

$display("FAIL T02: Expected X, Observed %b", output_y);
fail_count = fail_count + 1;

end

// ==================================
// VALIDATION TEST T03
// Constraint violation
// ==================================

$display("VALIDATION T03: INVALID INPUT");

reset = 0;
enable = 1;
input_a = 1;
input_b = 1'bz;

#10;

if (output_y === 1'bx) begin

$display("PASS T03: Invalid high-impedance input detected as X");
pass_count = pass_count + 1;

end

else begin

$display("FAIL T03: Expected X, Observed %b", output_y);
fail_count = fail_count + 1;

end

// ==================================
// FINAL SIMULATION SUMMARY
// ==================================

$display("--------------------------------");
$display("SIMULATION COMPLETED");
$display("TOTAL PASSED TESTS = %0d", pass_count);
$display("TOTAL FAILED TESTS = %0d", fail_count);
$display("--------------------------------");
// Final normal operation test
reset = 0;
enable = 1;
input_a = 1;
input_b = 1;

#10;

$display("FINAL OUTPUT = %b", output_y);

$finish;

end

endmodule