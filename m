From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.onnx: clean up dependencies
Date: Wed, 16 Oct 2024 06:26:25 +0000
Message-ID: <348902.c2415837751@nixpkgs.nixlore.dev>
In-Reply-To: <348902@nixpkgs.nixlore.dev>
References: <348902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348902#issuecomment-2415837751
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 348902` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  14 packages marked as broken and skipped:

- python311Packages.tf2onnx
- python311Packages.tf2onnx.dist
- rocmPackages.migraphx
- rocmPackages.mivisionx
- rocmPackages.mivisionx-cpu
- rocmPackages.mivisionx-hip
- rocmPackages_5.mivisionx
- rocmPackages_5.mivisionx-cpu
- rocmPackages_5.mivisionx-hip
- rocmPackages_5.mivisionx-opencl
- rocmPackages_6.migraphx
- rocmPackages_6.mivisionx
- rocmPackages_6.mivisionx-cpu
- rocmPackages_6.mivisionx-hip

  1 package failed to build:

- rocmPackages_5.migraphx

  56 packages built:

- deface
- deface.dist
- easyocr (python312Packages.easyocr)
- easyocr.dist (python312Packages.easyocr.dist)
- exo
- exo.dist
- immich-machine-learning
- immich-machine-learning.dist
- python311Packages.easyocr
- python311Packages.easyocr.dist
- python311Packages.fastembed
- python311Packages.fastembed.dist
- python311Packages.ffcv
- python311Packages.ffcv.dist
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
- python311Packages.pytorch-pfn-extras
- python311Packages.pytorch-pfn-extras.dist
- python311Packages.skl2onnx
- python311Packages.skl2onnx.dist
- python311Packages.sparsezoo
- python311Packages.sparsezoo.dist
- python311Packages.tinygrad
- python311Packages.tinygrad.dist
- python312Packages.fastembed
- python312Packages.fastembed.dist
- python312Packages.insightface
- python312Packages.insightface.dist
- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.onnx
- python312Packages.onnx.dist
- python312Packages.onnxconverter-common
- python312Packages.onnxconverter-common.dist
- python312Packages.onnxmltools
- python312Packages.onnxmltools.dist
- python312Packages.onnxruntime-tools
- python312Packages.onnxruntime-tools.dist
- python312Packages.pytorch-pfn-extras
- python312Packages.pytorch-pfn-extras.dist
- python312Packages.skl2onnx
- python312Packages.skl2onnx.dist
- python312Packages.sparsezoo
- python312Packages.sparsezoo.dist
- python312Packages.tinygrad
- python312Packages.tinygrad.dist
