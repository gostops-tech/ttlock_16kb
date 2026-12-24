// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "ttlock_flutter",
    platforms: [
        // The TTLock iOS SDK needs iOS 15.
        .iOS("15.0")
    ],
    products: [
        .library(name: "ttlock-flutter", targets: ["ttlock_flutter"])
    ],
    dependencies: [
        .package(name: "FlutterFramework", path: "../FlutterFramework"),
        // The TTLock iOS SDK. Tag 3.7.2 holds the same SDK binary as the pod
        // `TTLock` 3.7.0 in ttlock_flutter.podspec. SwiftPM rejects tag 3.7.0
        // itself, because its Package.swift declares unsafe build flags.
        .package(url: "https://github.com/ttlock/iOS_SDK_Demo.git", exact: "3.7.2")
    ],
    targets: [
        .target(
            name: "ttlock_flutter",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework"),
                .product(name: "TTLock", package: "iOS_SDK_Demo")
            ],
            cSettings: [
                .headerSearchPath("include/ttlock_flutter")
            ]
        )
    ]
)
