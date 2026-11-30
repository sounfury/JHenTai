// swift-tools-version: 5.9
import PackageDescription

// ONNX Runtime bindings from masicai/onnxruntime-swift-package-manager at
// 57f28b1fdd6fe33585370b146a46c597d6750953 (1.23.1). The plugin uses only the
// runtime product. Keep its original archive and checksum without resolving
// the unused extensions artifact from download.onnxruntime.ai.
let package = Package(
  name: "onnxruntime",
  platforms: [.iOS(.v15)],
  products: [
    .library(name: "onnxruntime", type: .static, targets: ["OnnxRuntimeBindings"])
  ],
  targets: [
    .target(
      name: "OnnxRuntimeBindings",
      dependencies: ["onnxruntime"],
      path: "objectivec",
      cxxSettings: [.define("SPM_BUILD")]
    ),
    .binaryTarget(
      name: "onnxruntime",
      url: "https://github.com/masicai/onnxruntime-swift-package-manager/releases/download/1.23.1/onnxruntime-libs-1.23.0.zip",
      checksum: "4bd86356e2d5aab1b8ece609bb9caa63161a6d79d21244da007f9fda6830ff3b"
    )
  ],
  cxxLanguageStandard: .cxx17
)
