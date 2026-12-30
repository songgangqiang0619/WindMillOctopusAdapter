// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "WindMillOctopusAdapter",
    platforms: [.iOS("12.0")],
    products: [
        .library(name: "OctopusAdapter", targets: ["OctopusAdapterSupport"])
    ],
    dependencies: [
        .package(url: "https://github.com/songgangqiang0619/WindMillSDK.git", exact: "5.12.2"),
        .package(url: "https://gitee.com/zy_octopus/octopus_ios_sdk.git", exact: "26.12.25")
    ],
    targets: [
        .binaryTarget(name: "WindMillOctopusAdapter", url: "https://sdkres.sigmob.cn/ToBid/ios/spm/product/sha256/061bd8b1cd012ecee5100074aa4b0fe9755f7a8a54b022e5b338a263e51783f8/WindMillOctopusAdapter.xcframework.zip", checksum: "061bd8b1cd012ecee5100074aa4b0fe9755f7a8a54b022e5b338a263e51783f8"),
        .target(name: "OctopusAdapterSupport", dependencies: [
            .target(name: "WindMillOctopusAdapter"),
            .product(name: "ToBidSDK", package: "windmillsdk"),
            .product(name: "OctopusSDK", package: "octopus_ios_sdk")
        ])
    ]
)
