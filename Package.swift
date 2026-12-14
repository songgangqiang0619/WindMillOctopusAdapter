// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "WindMillOctopusAdapter",
    platforms: [.iOS("12.0")],
    products: [
        .library(name: "OctopusAdapter", targets: ["OctopusAdapterSupport"])
    ],
    dependencies: [
        .package(url: "https://github.com/songgangqiang0619/WindMillSDK-spm.git", exact: "5.12.1"),
        .package(url: "https://gitee.com/zy_octopus/octopus_ios_sdk.git", exact: "26.11.19")
    ],
    targets: [
        .binaryTarget(name: "WindMillOctopusAdapter", url: "https://sdkres.sigmob.cn/ToBid/ios/spm/product/sha256/f3455792e743f37ce313812df6cbfd39ee4a0c142838aab3cfcb4d24e373d50d/WindMillOctopusAdapter.xcframework.zip", checksum: "f3455792e743f37ce313812df6cbfd39ee4a0c142838aab3cfcb4d24e373d50d"),
        .target(name: "OctopusAdapterSupport", dependencies: [
            .target(name: "WindMillOctopusAdapter"),
            .product(name: "ToBidSDK", package: "windmillsdk-spm"),
            .product(name: "OctopusSDK", package: "octopus_ios_sdk")
        ])
    ]
)
