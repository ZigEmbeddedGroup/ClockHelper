const std = @import("std");

pub fn build(b: *std.Build) void {
    const target = b.standardTargetOptions(.{});
    const optimize = b.standardOptimizeOption(.{});

    _ = b.addModule("clockhelper", .{
        .target = target,
        .optimize = optimize,
        .root_source_file = b.path("src/clocktree.zig"),
    });

    const clocktree_test = b.addTest(.{
        .name = "ClockTree_Test",
        .root_module = b.createModule(.{
            .root_source_file = b.path("src/clocktree.zig"),
            .target = b.graph.host,
            .optimize = .ReleaseSafe,
        }),
    });

    const clocktree_test_run = b.addRunArtifact(clocktree_test);

    const clocktree_step = b.step("test_clocktree", "Run clocktree unit tests");
    clocktree_step.dependOn(&clocktree_test_run.step);
}
