// swift-tools-version: 5.9
import PackageDescription

let packageVersion = "1.4.1"

let package = Package(
    name: "RazorpayCheckout",
    platforms: [
        .iOS(.v13)
    ],
    products: [
        // This product exposes everything needed to use Razorpay
        .library(
            name: "RazorpayCheckout",
            targets: [
                "RazorpayCheckout",
                "Razorpay",
                "RazorpayCore",
                "RazorpayStandard"
            ]
        ),
    ],
    targets: [
        .target(
            name: "RazorpayCheckout",
            dependencies: [
                .target(name: "Razorpay"),
                .target(name: "RazorpayCore"),
                .target(name: "RazorpayStandard"),
            ],
            path: "RazorpayCheckout/Sources/RazorpayCheckoutCore"
        ),

        .binaryTarget(
            name: "Razorpay",
            url: "https://github.com/razorpay/razorpay-pod/releases/download/1.5.10/Razorpay.xcframework.zip",
            checksum: "1436e88d9e7338d0d3f3556335bf73dcbbbadcc005004e40308d443026cf3cc6"
        ),

        .binaryTarget(
            name: "RazorpayStandard",
            url: "https://github.com/razorpay/razorpay-pod/releases/download/1.5.10/RazorpayStandard.xcframework.zip",
            checksum: "7562c81a0cfd5b511d2a6417e32b7a4eebd5641feb8ef9528daf16b2046e46cf"
        ),

        .binaryTarget(
            name: "RazorpayCore",
            url: "https://github.com/razorpay/razorpay-pod/releases/download/1.5.10/RazorpayCore.xcframework.zip",
            checksum: "6d79217974846205741c49370f01db0591777d13ff77aa815f32a9ddc70212e4"
        ),

        .testTarget(
            name: "RazorpayCheckoutTests",
            dependencies: ["RazorpayCheckout"],
            path: "RazorpayCheckout/Tests/RazorpayCheckoutTests"
        )
    ],
    swiftLanguageVersions: [.v5]
)
