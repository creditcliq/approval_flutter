// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "approval_flutter",
    platforms: [
        .iOS("15.0")
    ],
    products: [
        .library(name: "approval-flutter", targets: ["approval_flutter"])
    ],
    dependencies: [
        .package(name: "FlutterFramework", path: "../FlutterFramework")
    ],
    targets: [
        // Prebuilt native CreditChek SDK. Its resources (Assets.car, Core ML
        // accessory classifier) ship inside the framework's own bundle.
        .binaryTarget(
            name: "approval_ios",
            path: "Frameworks/approval_ios.xcframework"
        ),
        .target(
            name: "approval_flutter",
            dependencies: [
                "approval_ios",
                .product(name: "FlutterFramework", package: "FlutterFramework")
            ],
            linkerSettings: [
                .linkedFramework("UIKit"),
                .linkedFramework("AVFoundation"),
                .linkedFramework("Vision"),
                .linkedFramework("CoreML"),
                .linkedFramework("Combine"),
                .linkedFramework("SwiftUI")
            ]
        )
    ]
)
