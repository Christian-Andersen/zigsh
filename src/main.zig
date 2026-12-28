const std = @import("std");

const cat = @import("cat.zig");
const mkdir = @import("mkdir.zig");

pub fn main(init: std.process.Init) !void {
    const io = init.io;
    var stdout_buffer: [256]u8 = undefined;
    var stdout_writer = std.Io.File.stdout().writer(io, &stdout_buffer);
    const stdout = &stdout_writer.interface;
    var stdin_buffer: [256]u8 = undefined;
    var stdin_reader = std.Io.File.stdin().reader(io, &stdin_buffer);
    const stdin = &stdin_reader.interface;

    while (true) {
        try stdout.print("> ", .{});
        try stdout.flush();
        const line = (try stdin.takeDelimiter('\n')) orelse break;
        // TODO(christian): actually use the command
        try stdout.print("{s}\n", .{line});
        try stdout.flush();
    }
}
