`define OPCODE_LUI    7'b01_101_11
`define OPCODE_AUIPC  7'b00_101_11
`define OPCODE_JAL    7'b11_011_11
`define OPCODE_JALR   7'b11_001_11
`define OPCODE_BRANCH 7'b11_000_11
`define OPCODE_LOAD   7'b00_000_11
`define OPCODE_STORE  7'b01_000_11
`define OPCODE_OP_IMM 7'b00_100_11
`define OPCODE_OP     7'b01_100_11

module control_unit (
    input  logic [6:0] opcode,

    output logic       write_en
);

always_comb begin
    case(opcode)
        `OPCODE_LUI    : write_en = 1'b1;
        `OPCODE_AUIPC  : write_en = 1'b1;
        `OPCODE_JAL    : write_en = 1'b1;
        `OPCODE_JALR   : write_en = 1'b1;
        `OPCODE_BRANCH : write_en = 1'b0;
        `OPCODE_LOAD   : write_en = 1'b1;
        `OPCODE_STORE  : write_en = 1'b0;
        `OPCODE_OP_IMM : write_en = 1'b1;
        `OPCODE_OP     : write_en = 1'b1;
        default        : write_en = 1'b0;
    endcase
end

endmodule
