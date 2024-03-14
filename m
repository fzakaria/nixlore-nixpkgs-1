From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.onnx: add patches for CVE-2024-27318 & CVE-2024-27319
Date: Thu, 14 Mar 2024 18:58:45 +0000
Message-ID: <295144.r1937514144@nixpkgs.nixlore.dev>
In-Reply-To: <295144@nixpkgs.nixlore.dev>
References: <295144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295144#pullrequestreview-1937514144
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Patches looks good, nixpkgs-review on Linux x86_64 does not show new failures.

Result of `nixpkgs-review pr 295144` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  11 packages failed to build:

- python311Packages.ffcv
- python311Packages.ffcv.dist
- python311Packages.pytorch-pfn-extras
- python311Packages.pytorch-pfn-extras.dist
- python311Packages.tf2onnx
- python311Packages.tf2onnx.dist
- python312Packages.paddle2onnx
- python312Packages.paddle2onnx.dist
- rocmPackages.mivisionx (rocmPackages.mivisionx-hip ,rocmPackages_5.mivisionx ,rocmPackages_5.mivisionx-hip)
- rocmPackages.mivisionx-cpu (rocmPackages_5.mivisionx-cpu)
- rocmPackages.mivisionx-opencl (rocmPackages_5.mivisionx-opencl)

  29 packages built:

- deface
- deface.dist
- easyocr (python311Packages.easyocr)
- easyocr.dist (python311Packages.easyocr.dist)
- python311Packages.fastembed
- python311Packages.fastembed.dist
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
- python312Packages.fastembed
- python312Packages.fastembed.dist
- python312Packages.onnx
- python312Packages.onnx.dist
- python312Packages.onnxconverter-common
- python312Packages.onnxconverter-common.dist
- python312Packages.onnxruntime-tools
- python312Packages.onnxruntime-tools.dist
- rocmPackages.migraphx (rocmPackages_5.migraphx)

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
