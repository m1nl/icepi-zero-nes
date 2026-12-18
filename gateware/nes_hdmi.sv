// ---------------------------------------------------------------------------
// Copyright 2026 Mateusz Nalewajski
//
// This program is free software: you can redistribute it and/or modify
// it under the terms of the GNU General Public License as published by
// the Free Software Foundation, either version 3 of the License, or
// (at your option) any later version.
//
// This program is distributed in the hope that it will be useful,
// but WITHOUT ANY WARRANTY; without even the implied warranty of
// MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the
// GNU General Public License for more details.
//
// You should have received a copy of the GNU General Public License
// along with this program. If not, see <https://www.gnu.org/licenses/>.
//
// SPDX-License-Identifier: GPL-3.0-or-later
// ---------------------------------------------------------------------------

`default_nettype none
`timescale 1 ns / 1 ps
module nes_hdmi #(
    parameter VIDEO_ID_CODE = 2,  // 720x480
    parameter BIT_WIDTH = VIDEO_ID_CODE < 4 ? 10 : VIDEO_ID_CODE == 4 ? 11 : 12,
    parameter BIT_HEIGHT = VIDEO_ID_CODE == 16 ? 11 : 10,
    parameter AUDIO_RATE = 48000,
    parameter AUDIO_BIT_WIDTH = 24
) (
    input  wire clk_pixel,
    input  wire reset,
    input  wire [23:0] rgb,
    input  wire [AUDIO_BIT_WIDTH-1:0] audio_sample_word_0,
    input  wire [AUDIO_BIT_WIDTH-1:0] audio_sample_word_1,
    output wire audio_sample_en,

    output wire [9:0] tmds_0,
    output wire [9:0] tmds_1,
    output wire [9:0] tmds_2,

    output wire [BIT_WIDTH-1:0] cx,
    output wire [BIT_HEIGHT-1:0] cy
);

hdmi #(
  .VIDEO_ID_CODE(VIDEO_ID_CODE),
  .BIT_WIDTH(BIT_WIDTH),
  .BIT_HEIGHT(BIT_HEIGHT),
  .AUDIO_RATE(AUDIO_RATE),
  .AUDIO_BIT_WIDTH(AUDIO_BIT_WIDTH),
  .FRAME_WIDTH(859),
  .FRAME_HEIGHT(523),
  .SCREEN_WIDTH(720),
  .SCREEN_HEIGHT(480),
  .HSYNC_PULSE_START(16),
  .HSYNC_PULSE_SIZE(62),
  .VSYNC_PULSE_START(9),
  .VSYNC_PULSE_SIZE(6),
  .INVERT(1),
  .VENDOR_NAME(64'h4e45530000000000),  // NES
  .PRODUCT_DESCRIPTION(128'h4e455300000000000000000000000000),  // NES
  .SOURCE_DEVICE_INFORMATION(8'h08)  // Game
) hdmi_0 (.*);

endmodule
`default_nettype wire
// vim:ts=2 sw=2 tw=120 et
