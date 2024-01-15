From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnx: Fix build
Date: Mon, 15 Jan 2024 15:46:22 +0000
Message-ID: <281011.c1892410637@nixpkgs.nixlore.dev>
In-Reply-To: <281011@nixpkgs.nixlore.dev>
References: <281011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281011#issuecomment-1892410637
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 281011` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- piper-train
- piper-train.dist

  37 packages failed to build:

- aitrack
- deface
- deface.dist
- livecaptions
- monado
- obs-studio-plugins.obs-backgroundremoval
- onnxruntime
- onnxruntime.dev
- onnxruntime.dist
- opencomposite-helper
- piper-phonemize
- piper-tts
- python311Packages.fastembed
- python311Packages.fastembed.dist
- python311Packages.faster-whisper
- python311Packages.faster-whisper.dist
- python311Packages.ffcv
- python311Packages.ffcv.dist
- python311Packages.insightface
- python311Packages.insightface.dist
- python311Packages.mmcv
- python311Packages.mmcv.dist
- python311Packages.onnxruntime
- python311Packages.onnxruntime.dist
- python311Packages.piper-phonemize
- python311Packages.piper-phonemize.dist
- python311Packages.pytorch-pfn-extras
- python311Packages.pytorch-pfn-extras.dist
- python311Packages.tf2onnx
- python311Packages.tf2onnx.dist
- python312Packages.piper-phonemize
- python312Packages.piper-phonemize.dist
- rocmPackages.mivisionx (rocmPackages.mivisionx-hip)
- rocmPackages.mivisionx-cpu
- rocmPackages.mivisionx-opencl
- whisper-ctranslate2
- whisper-ctranslate2.dist

  13 packages built:

- easyocr (python311Packages.easyocr)
- easyocr.dist (python311Packages.easyocr.dist)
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
