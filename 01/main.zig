const std = @import("std");
const print = std.debug.print;

const Entry = struct {
    number: u32,
    count: u32,
};

fn highestFirst(_: void, a: Entry, b: Entry) bool {
    return a.count > b.count;
}

pub fn main(init: std.process.Init) !u8 {
    const path = "data.txt";

    var map = read_file(init, path) catch |err| {
        print("Błąd: {any}\n", .{err});
        return 1;
    };

    defer map.deinit();

    const entries = try init.gpa.alloc(Entry, map.count());
    defer init.gpa.free(entries);

    var it = map.iterator();

    var i: usize = 0;
    while (it.next()) |entry| : (i += 1) {
        entries[i] = .{ .number = entry.key_ptr.*, .count = entry.value_ptr.* };
    }

    std.mem.sort(Entry, entries, {}, highestFirst);

    // for (entries) |entry| {
    //     print("{}: {}\n", .{ entry.number, entry.count });
    // }

    const res: u64 = entries[0].number * entries[1].number * entries[2].number;

    print("res = {any}\n", .{res});

    return 0;
}

pub fn read_file(init: std.process.Init, path: []const u8) !std.AutoHashMap(u32, u32) {
    const io = init.io;
    const file = try std.Io.Dir.cwd().openFile(io, path, .{});
    var map = std.AutoHashMap(u32, u32).init(init.gpa);
    defer file.close(io);
    errdefer map.deinit();

    var file_buffer: [4096]u8 = undefined;
    var reader = file.reader(io, &file_buffer);

    while (try reader.interface.takeDelimiter('\n')) |line| {
        const trimmed = std.mem.trim(u8, line, " \r\t");
        if (trimmed.len == 0) continue;

        const number = try std.fmt.parseInt(u32, trimmed, 10);
        const entry = try map.getOrPut(number);

        if (!entry.found_existing) entry.value_ptr.* = 0;
        entry.value_ptr.* += 1;
    }

    return map;
}
