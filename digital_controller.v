`timescale 1ns / 1ps

// ==========================================
// SWYNEX VLSI INTERNSHIP - TASK 2
// Project: Digital Controller
// Module: digital_controller
// ==========================================

module digital_controller (

    // Input signals
    input wire reset,
    input wire enable,
    input wire input_a,
    input wire input_b,

    // Output signal
    output wire output_y

);

    // Digital controller Boolean logic
    // Output is HIGH only when:
    // reset = 0
    // enable = 1
    // input_a = 1
    // input_b = 1

    assign output_y =
        (~reset) & enable & input_a & input_b;

endmodule
