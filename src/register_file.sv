module register_file #(
    parameter  DATA_WIDTH = 32,
    parameter  DATA_DEPTH = 32,
    localparam ADDR_WIDTH = $clog2(DATA_DEPTH)
) (
    input  logic                  clk,
    input  logic                  rst,
    input  logic                  write_en,

    input  logic [ADDR_WIDTH-1:0] rs1_addr,
    output logic [DATA_WIDTH-1:0] rs1_data,

    input  logic [ADDR_WIDTH-1:0] rs2_addr,
    output logic [DATA_WIDTH-1:0] rs2_data,

    input  logic [ADDR_WIDTH-1:0] rd_addr,
    input  logic [DATA_WIDTH-1:0] rd_data
);

// register x0 is hardwired to zero
logic [DATA_WIDTH-1:0] register [DATA_DEPTH-1:1];

always_comb begin
    rs1_data = (rs1_addr == 'b0) ? 'b0 : register[rs1_addr];
    rs2_data = (rs2_addr == 'b0) ? 'b0 : register[rs2_addr];
end

always_ff @(posedge clk or negedge rst) begin

    if (~rst) begin
        for (int i = 1; i < DATA_DEPTH; i++)
            register[i] <= 'b0;
    end

    else begin
        if (write_en && rd_addr != 'b0)
            register[rd_addr] <= rd_data;
    end

end

endmodule
