From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [23.11] python311Packages.onnx: add patches for CVE-2024-27318 & CVE-2024-27319
Date: Mon, 01 Apr 2024 19:42:52 +0000
Message-ID: <295967.c2030434663@nixpkgs.nixlore.dev>
In-Reply-To: <295967@nixpkgs.nixlore.dev>
References: <295967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295967#issuecomment-2030434663
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does not seem to trigger new build failures on aarch64.

Result of `nixpkgs-review pr 295967` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  18 packages marked as broken and skipped:

- piper-train
- piper-train.dist
- python310Packages.faster-whisper
- python310Packages.faster-whisper.dist
- python311Packages.faster-whisper
- python311Packages.faster-whisper.dist
- rocmPackages.migraphx
- rocmPackages.mivisionx
- rocmPackages.mivisionx-cpu
- rocmPackages.mivisionx-hip
- rocmPackages.mivisionx-opencl
- rocmPackages_5.migraphx
- rocmPackages_5.mivisionx
- rocmPackages_5.mivisionx-cpu
- rocmPackages_5.mivisionx-hip
- rocmPackages_5.mivisionx-opencl
- whisper-ctranslate2
- whisper-ctranslate2.dist

  22 packages failed to build:

- deface
- deface.dist
- python310Packages.ffcv
- python310Packages.ffcv.dist
- python310Packages.insightface
- python310Packages.insightface.dist
- python310Packages.mmcv
- python310Packages.mmcv.dist
- python310Packages.pytorch-pfn-extras
- python310Packages.pytorch-pfn-extras.dist
- python310Packages.tf2onnx
- python310Packages.tf2onnx.dist
- python311Packages.ffcv
- python311Packages.ffcv.dist
- python311Packages.insightface
- python311Packages.insightface.dist
- python311Packages.mmcv
- python311Packages.mmcv.dist
- python311Packages.pytorch-pfn-extras
- python311Packages.pytorch-pfn-extras.dist
- python311Packages.tf2onnx
- python311Packages.tf2onnx.dist

  44 packages built:

- aitrack
- easyocr (python311Packages.easyocr)
- easyocr.dist (python311Packages.easyocr.dist)
- livecaptions
- monado
- onnxruntime
- onnxruntime.dev
- onnxruntime.dist
- python310Packages.easyocr
- python310Packages.easyocr.dist
- python310Packages.fastembed
- python310Packages.fastembed.dist
- python310Packages.onnx
- python310Packages.onnx.dist
- python310Packages.onnxconverter-common
- python310Packages.onnxconverter-common.dist
- python310Packages.onnxmltools
- python310Packages.onnxmltools.dist
- python310Packages.onnxruntime
- python310Packages.onnxruntime-tools
- python310Packages.onnxruntime-tools.dist
- python310Packages.onnxruntime.dist
- python310Packages.paddle2onnx
- python310Packages.paddle2onnx.dist
- python310Packages.piper-phonemize
- python310Packages.piper-phonemize.dist
- python310Packages.skl2onnx
- python310Packages.skl2onnx.dist
- python311Packages.fastembed
- python311Packages.fastembed.dist
- python311Packages.onnx
- python311Packages.onnx.dist
- python311Packages.onnxconverter-common
- python311Packages.onnxconverter-common.dist
- python311Packages.onnxmltools
- python311Packages.onnxmltools.dist
- python311Packages.onnxruntime
- python311Packages.onnxruntime-tools
- python311Packages.onnxruntime-tools.dist
- python311Packages.onnxruntime.dist
- python311Packages.piper-phonemize
- python311Packages.piper-phonemize.dist
- python311Packages.skl2onnx
- python311Packages.skl2onnx.dist
