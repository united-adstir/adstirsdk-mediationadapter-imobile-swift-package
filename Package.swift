// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "AdstirSDKMediationAdapterIMobile",
    platforms: [.iOS(.v13)],
    products: [
        .library(
            name: "AdstirAdsMediationAdapterIMobile",
            targets: ["AdstirAdsMediationAdapterIMobileTarget"]),
    ],
    dependencies: [
        .package(
            url: "https://github.com/united-adstir/adstirsdk-swift-package.git",
            exact: "2.17.10"
        ),
        .package(
            url: "https://github.com/imobile/adnw-sdk-ios.git",
            exact: "2.3.4"
        ),
    ],
    targets: [
        .target(
            name: "AdstirAdsMediationAdapterIMobileTarget",
            dependencies: [
                .target(name: "IMobileAdapter"),
                .product(name: "AdstirAds", package: "adstirsdk-swift-package"),
                .product(name: "ImobileSdkAds", package: "adnw-sdk-ios"),
            ],
            path: "Sources/AdstirSDKMediationAdapterIMobile-Swift-Package"
        ),
        .binaryTarget(
            name: "IMobileAdapter",
            url: "https://dl.ad-stir.com/sdk/spm/2.17.10/AdstirAdsMediationAdapterIMobile.xcframework.zip",
            checksum: "472cfa50e4c379facb1001e84165182012959dbc252bc709f0aad5dc28e0f54d"
        ),
    ]
)
