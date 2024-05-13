From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: fix `x86_64-darwin` build
Date: Mon, 13 May 2024 21:50:07 +0000
Message-ID: <311470.c2108861791@nixpkgs.nixlore.dev>
In-Reply-To: <311470@nixpkgs.nixlore.dev>
References: <311470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311470#issuecomment-2108861791
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 311470` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  12 packages marked as broken and skipped:

- python311Packages.faster-whisper
- python311Packages.faster-whisper.dist
- python311Packages.mmcv
- python311Packages.mmcv.dist
- python311Packages.tf2onnx
- python311Packages.tf2onnx.dist
- python312Packages.mmcv
- python312Packages.mmcv.dist
- whisper-ctranslate2
- whisper-ctranslate2.dist
- wyoming-faster-whisper
- wyoming-faster-whisper.dist

  8 packages failed to build:

- magika (python311Packages.magika)
- magika.dist (python311Packages.magika.dist)
- python311Packages.fastembed
- python311Packages.fastembed.dist
- python312Packages.fastembed
- python312Packages.fastembed.dist
- python312Packages.magika
- python312Packages.magika.dist

  45 packages built:

- deface
- deface.dist
- onnxruntime
- onnxruntime.dev
- onnxruntime.dist
- piper-phonemize
- piper-tts
- private-gpt
- private-gpt.dist
- python311Packages.chromadb
- python311Packages.chromadb.dist
- python311Packages.insightface
- python311Packages.insightface.dist
- python311Packages.llama-index
- python311Packages.llama-index-cli
- python311Packages.llama-index-cli.dist
- python311Packages.llama-index-vector-stores-chroma
- python311Packages.llama-index-vector-stores-chroma.dist
- python311Packages.llama-index.dist
- python311Packages.onnxruntime
- python311Packages.onnxruntime.dist
- python311Packages.piper-phonemize
- python311Packages.piper-phonemize.dist
- python311Packages.private-gpt
- python311Packages.private-gpt.dist
- python311Packages.pysilero-vad
- python311Packages.pysilero-vad.dist
- python312Packages.chromadb
- python312Packages.chromadb.dist
- python312Packages.insightface
- python312Packages.insightface.dist
- python312Packages.llama-index
- python312Packages.llama-index-cli
- python312Packages.llama-index-cli.dist
- python312Packages.llama-index-vector-stores-chroma
- python312Packages.llama-index-vector-stores-chroma.dist
- python312Packages.llama-index.dist
- python312Packages.onnxruntime
- python312Packages.onnxruntime.dist
- python312Packages.piper-phonemize
- python312Packages.piper-phonemize.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist
- python312Packages.pysilero-vad
- python312Packages.pysilero-vad.dist
