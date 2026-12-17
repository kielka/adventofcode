const std = @import("std");
const print = std.debug.print;

const road = "roygbv";

pub fn solution(search_string: []const u8) u64 {
    var distance: u64 = 0;
    var index: u64 = 0;

    while (index < search_string.len) {
        distance += 1;
        if (road[distance % road.len] == search_string[index]) {
            index += 1;
        }
    }

    return distance;
}
pub fn main() !u8 {
    const main_str = "gvvggogbvogbbrrvgvrbgbbggrvorvoobovggoogorgvbvbrorgbvorogggbvvogogogbobvgrvbrbbgbbgorvvogbbogbgbbrgooobbgrgbvrggvvbovorbrvggrrvgbrogbbvbovbbrbrrggbvbvgorbvobbobbbrbrgvbggvgbobbgrvrbbrrobbgobobgrroooogbgbbgbgbvobogrorovogrbbvgggrgbggbrrrbvgrrgoggrgbrbgrbgrbvgbogorogvobovoggrvrroobbrorgrggogorbroggvrvrrrgbooogbrbbrbvrrgggbboovgrrbggvgrbboboorvggborboobvvgbgbgrbgrrbroobboobvrrgbgggrogborgrrgogoobrrrovgbbvobooggvggrgobogbbrrbbvobovggrgrovrgrrgrvboobvggovbggboorovbovgbbgoobbvbgorovgrrrvbbrovbbgbbgbbgogrbrbgbbgrogobbggbgoboogbbgggbbrbgvvrvbrrgbroorgbbgoorgbbbggbogbgovrgobbbvrgorrrggobooogbgbrbbbrobbovvbgooogbovbvbbroogbrvvbgrorbbovbrggboggrbbogvrrbbggggbrggggggboogrrovogbrbvbvbrrgogrgoobgbbooobrvrrvggovvggborogvbbroggbbbgrbogrrbobggbggrbovrbvbrrgrrrgobrgbgbobororbgbgvbbbvrrrorgobobovbogrobbrbgogvbobgovrgbgggvggrggbroogvvrvggobobrovrogrorvrborrgoggbrggbrggbgrgbbgbbggoggroogrbvbooorrbobvgbbogovgorvvgggvobovrbrgobvrrobbgbrrbrrrobbgrvrgorbbrbvbvobbogrbgbgrooobvbobgbgboggbrgggbbvbggoogrgrovogrggvbrrrrobrovgboorggrrrbvorgborvbgvvroggbrrrr";

    print("{any}\n", .{solution(main_str)});

    return 0;
}

test {
    try std.testing.expectEqual(@as(u64, 16), solution("obbvb"));
    try std.testing.expectEqual(@as(u64, 30), solution("vbgyor"));
    try std.testing.expectEqual(@as(u64, 35), solution("vvvvvv"));
}
