// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "CapgoCapacitorAlarm",
    platforms: [.iOS(.v16)],
    products: [
        .library(
            name: "CapgoCapacitorAlarm",
            targets: ["CapgoAlarmPlugin"])
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor.git", from: "9.0.0")
    ],
    targets: [
        .target(
            name: "CapgoAlarmPlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor")
            ],
            path: "ios/Sources/CapgoAlarmPlugin"),
        .testTarget(
            name: "CapgoAlarmPluginTests",
            dependencies: ["CapgoAlarmPlugin"],
            path: "ios/Tests/CapgoAlarmPluginTests")
    ]
)
