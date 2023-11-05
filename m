From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.onnx: fix build on darwin
Date: Sun, 05 Nov 2023 19:08:54 +0000
Message-ID: <265671.c1793819644@nixpkgs.nixlore.dev>
In-Reply-To: <265671@nixpkgs.nixlore.dev>
References: <265671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265671#issuecomment-1793819644
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 265671` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  8 packages marked as broken and skipped:

- python310Packages.insightface
- python310Packages.insightface.dist
- python310Packages.tf2onnx
- python310Packages.tf2onnx.dist
- python311Packages.insightface
- python311Packages.insightface.dist
- python311Packages.tf2onnx
- python311Packages.tf2onnx.dist

  18 packages failed to build:

- piper-phonemize
- piper-tts
- python310Packages.ffcv
- python310Packages.ffcv.dist
- python310Packages.mmcv
- python310Packages.mmcv.dist
- python310Packages.piper-phonemize
- python310Packages.piper-phonemize.dist
- python310Packages.pytorch-pfn-extras
- python310Packages.pytorch-pfn-extras.dist
- python311Packages.ffcv
- python311Packages.ffcv.dist
- python311Packages.mmcv
- python311Packages.mmcv.dist
- python311Packages.piper-phonemize
- python311Packages.piper-phonemize.dist
- python311Packages.pytorch-pfn-extras
- python311Packages.pytorch-pfn-extras.dist

  37 packages built:

- deface
- deface.dist
- easyocr (python311Packages.easyocr)
- easyocr.dist (python311Packages.easyocr.dist)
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
- python311Packages.skl2onnx
- python311Packages.skl2onnx.dist
