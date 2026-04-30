import ArgumentParser
import Foundation

enum Dice: String, ExpressibleByArgument {
    case d4, d6, d8, d10, d12, d20, d100
}

@main
struct VirtualDice: ParsableCommand {
    @Argument(help: "You can roll a d4, d6, d8, d10, d12, d20 or d100.")
    var dice: Dice

    @Option(name: .shortAndLong)
    var modifer = 0

    func roll(range: Int) {
        var sides = Int.random(in: 1 ..< range)
        if modifer >= 1 {
            sides += modifer
        }
        print("\(sides)")
    }

    mutating func run() throws {
        switch dice {
        case .d4:
            roll(range: 4)
        case .d6:
            roll(range: 6)
        case .d8:
            roll(range: 8)
        case .d10:
            roll(range: 10)
        case .d12:
            roll(range: 12)
        case .d20:
            roll(range: 20)
        case .d100:
            roll(range: 100)
        }
    }
}
