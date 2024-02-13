From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abseil-cpp_202301: 20230125.3 -> 20230125.4
Date: Tue, 13 Feb 2024 12:34:56 +0000
Message-ID: <288495.c1941425911@nixpkgs.nixlore.dev>
In-Reply-To: <288495@nixpkgs.nixlore.dev>
References: <288495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288495#issuecomment-1941425911
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 288495` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages failed to build:

- python311Packages.ffcv
- python311Packages.ffcv.dist
- python311Packages.pytorch-pfn-extras
- python311Packages.pytorch-pfn-extras.dist
- python311Packages.tf2onnx
- python311Packages.tf2onnx.dist
- rocmPackages.mivisionx (rocmPackages.mivisionx-hip)
- rocmPackages.mivisionx-cpu
- rocmPackages.mivisionx-opencl

  20 packages built:

- abseil-cpp_202301
- deface
- deface.dist
- easyocr (python311Packages.easyocr)
- easyocr.dist (python311Packages.easyocr.dist)
- python311Packages.insightface
- python311Packages.insightface.dist
- python311Packages.mmcv
- python311Packages.mmcv.dist
- python311Packages.onnx
- python311Packages.onnx.dist
- python311Packages.onnxconverter-common
- python311Packages.onnxconverter-common.dist
- python311Packages.onnxmltools
- python311Packages.onnxmltools.dist
- python311Packages.onnxruntime-tools
- python311Packages.onnxruntime-tools.dist
- python311Packages.skl2onnx
- python311Packages.skl2onnx.dist
- rocmPackages.migraphx
