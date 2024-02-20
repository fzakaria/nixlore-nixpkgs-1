From: "cbourjau" <cbourjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: Use default gtest
Date: Tue, 20 Feb 2024 20:16:16 +0000
Message-ID: <290249.c1954985191@nixpkgs.nixlore.dev>
In-Reply-To: <290249@nixpkgs.nixlore.dev>
References: <290249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290249#issuecomment-1954985191
X-GitHub-Login: cbourjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 290249` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python311Packages.tf2onnx
- python311Packages.tf2onnx.dist

  10 packages failed to build:

- deface
- deface.dist
- python311Packages.fastembed
- python311Packages.fastembed.dist
- python311Packages.insightface
- python311Packages.insightface.dist
- python311Packages.mmcv
- python311Packages.mmcv.dist
- python312Packages.fastembed
- python312Packages.fastembed.dist

  13 packages built:

- onnxruntime
- onnxruntime.dev
- onnxruntime.dist
- piper-phonemize
- piper-tts
- python311Packages.onnxruntime
- python311Packages.onnxruntime.dist
- python311Packages.piper-phonemize
- python311Packages.piper-phonemize.dist
- python312Packages.onnxruntime
- python312Packages.onnxruntime.dist
- python312Packages.piper-phonemize
- python312Packages.piper-phonemize.dist
