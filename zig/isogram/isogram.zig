const std = @import("std");

pub fn isIsogram(str: []const u8) bool {
    var seen: [26]bool = @splat(false);
    for (str) |char| {
        if (!std.ascii.isAlphabetic(char)) continue;
        const index = std.ascii.toLower(char) - 'a';
        if (seen[index]) return false;
        seen[index] = true;
    }
    return true;
}
