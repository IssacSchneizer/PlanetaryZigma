const std = @import("std");
const testing = @import("test.zig");
// const Physics = @import("Physics.zig");

// physics: *Physics,
number: f32,

pub const InitSystems = *const fn (*@This(), *std.mem.Allocator, io: *std.Io) callconv(.c) u32;
pub const DeinitSystems = *const fn (*@This(), *std.mem.Allocator, io: *std.Io) callconv(.c) void;
pub const UpdateSystems = *const fn (*@This(), *std.mem.Allocator, *std.Io, f32) callconv(.c) void;
// pub const ReloadSystems = *const fn (*@This(), *std.mem.Allocator, bool) callconv(.c) void;

export fn initSystems(self: *@This(), allocator: *std.mem.Allocator, io: *std.Io) u32 {
    _ = io;
    // _ = self;
    _ = allocator;
    self.number = 0;
    // testing.foo();

    _ = std.c.write(1, "hello\n", 6);

    // defer threaded.deinit();
    // var stdout_writer_buffer: [255]u8 = undefined;
    // var stdout_writer: std.Io.File.Writer = .init(.stdout(), io, &stdout_writer_buffer);
    // const stdout = &stdout_writer.interface;
    //
    // stdout.print("hello\n", .{}) catch {};
    // stdout.flush() catch {};
    // self.physics = Physics.init(allocator) catch |err| return @intFromError(err);
    return 0;
}

export fn deinit(self: *@This(), allocator: *std.mem.Allocator, io: *std.Io) void {
    _ = io;
    // _ = self;
    _ = allocator;
    _ = std.c.write(1, "hello\n", 6);
    self.number += 1;
    // var query = world.query(&.{ecs.Collider});
    // while (query.next()) |entry| {
    //     var collider = entry.getPtr(ecs.Collider, world).?;
    //     if (collider.shape == .mesh) {
    //         collider.shape.mesh.vertices.deinit(allocator.*);
    //         collider.shape.mesh.indices.deinit(allocator.*);
    //     }
    // }
    //
    // self.physics.deinit(allocator.*);
    // allocator.destroy(self.physics);

    // for (0..self.mesh_shapes.items.len) |i| {
    //     self.mesh_shapes.items[i].indices.deinit(allocator.*);
    //     self.mesh_shapes.items[i].vertices.deinit(allocator.*);
    // }
    // self.mesh_shapes.deinit(allocator.*);
}

export fn update(self: *@This(), alloc: *std.mem.Allocator, io: *std.Io, delta_time: f32) void {
    // self.number += delta_time;
    _ = delta_time;
    // _ = self;
    self.number -= 1;
    std.debug.print("{s}\n", .{std.fmt.allocPrint(alloc.*, "huh {d}", .{6}) catch unreachable});
    std.debug.print("{s}\n", .{std.fmt.allocPrint(alloc.*, "huh {d}", .{7}) catch unreachable});

    std.Io.Clock.Duration.sleep(.{ .clock = .awake, .raw = .fromMilliseconds(100) }, io.*) catch unreachable;
    //
}
