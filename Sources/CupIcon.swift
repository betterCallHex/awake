import AppKit

enum CupIcon: CaseIterable {
    case outlined, steaming, onSaucer

    var image: NSImage {
        let pixels = pixels
        let image = NSImage(size: NSSize(width: 16, height: 16), flipped: true) { _ in
            pixels.forEach { $0.fill() }
            return true
        }
        image.isTemplate = true
        image.accessibilityDescription = accessibilityDescription
        return image
    }

    var art: [String] {
        switch self {
        case .outlined: return [
            "................",
            "................",
            "................",
            "................",
            "................",
            "................",
            "..##########....",
            "..#........###..",
            "..#........#..#.",
            "..#........#..#.",
            "..#........#..#.",
            "..#........###..",
            "..#........#....",
            "...########.....",
            ".##############.",
            "................",
        ]
        case .steaming: return [
            "................",
            "....#..#..#.....",
            "...#..#..#......",
            "....#..#..#.....",
            "...#..#..#......",
            "................",
            "..##########....",
            "..############..",
            "..##########..#.",
            "..##########..#.",
            "..##########..#.",
            "..############..",
            "..##########....",
            "...########.....",
            "................",
            "................",
        ]
        case .onSaucer: return [
            "................",
            "................",
            "................",
            "................",
            "................",
            "................",
            "..##########....",
            "..############..",
            "..##########..#.",
            "..##########..#.",
            "..##########..#.",
            "..############..",
            "..##########....",
            "...########.....",
            ".##############.",
            "................",
        ]
        }
    }

    private var pixels: [NSRect] {
        art.enumerated().flatMap { row, line in
            line.enumerated().filter { $0.element == "#" }.map { NSRect(x: $0.offset, y: row, width: 1, height: 1) }
        }
    }

    private var accessibilityDescription: String {
        switch self {
        case .outlined: return "Awake: off"
        case .steaming: return "Awake: on automatically"
        case .onSaucer: return "Awake: on"
        }
    }
}
