// swift-tools-version: 6.0
import PackageDescription

let package = Package(
  name: "LevelPlay-Bigo-Adapter-Swift-Package",
  platforms: [.iOS(.v12)],
  products: [
    .library(name: "BigoAdapter", targets: ["BigoAdapter"]),
  ],
  dependencies: [
    .package(url: "https://github.com/bigo-ads/BigoADS-Swift-Package", exact: "6.3.0"),
    .package(url: "https://github.com/ironsource-mobile/LevelPlay-Swift-Package", "9.0.0"..<"10.0.0"),
  ],
  targets: [
    .target(
      name: "BigoAdapter",
      dependencies: [
        "BigoAdapterSDK",
        .product(name: "BigoADS", package: "BigoADS-Swift-Package"),
        .product(name: "UnityMediationSDK", package: "LevelPlay-Swift-Package"),
      ]
    ),
    .binaryTarget(
      name: "BigoAdapterSDK",
      url: "https://raw.githubusercontent.com/ironsource-mobile/iOS-adapters/master/bigo-adapter/5.14.0/ISBigoAdapter5.14.0.zip",
      checksum: "2f5a810dc2a83a02750ae1c027bb9a3bd406665d8a5ab415364fa3b6535cb399"
    )
  ]
)
