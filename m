From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: fix build on darwin
Date: Sun, 12 Jan 2025 14:04:49 +0000
Message-ID: <373145.c2585748109@nixpkgs.nixlore.dev>
In-Reply-To: <373145@nixpkgs.nixlore.dev>
References: <373145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373145#issuecomment-2585748109
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 373145`

---
### `x86_64-darwin`

  :fast_forward: 2 packages marked as broken and skipped:

- python312Packages.mmcv
- python312Packages.mmcv.dist

  :x: 32 packages failed to build:

- magika (python312Packages.magika)
- magika.dist (python312Packages.magika.dist)
- open-webui
- open-webui.dist
- piper-phonemize
- piper-tts
- private-gpt
- private-gpt.dist
- python312Packages.fastembed
- python312Packages.fastembed.dist
- python312Packages.insightface
- python312Packages.insightface.dist
- python312Packages.llama-index
- python312Packages.llama-index-cli
- python312Packages.llama-index-cli.dist
- python312Packages.llama-index-vector-stores-chroma
- python312Packages.llama-index-vector-stores-chroma.dist
- python312Packages.llama-index.dist
- python312Packages.piper-phonemize
- python312Packages.piper-phonemize.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist
- python313Packages.fastembed
- python313Packages.fastembed.dist
- python313Packages.faster-whisper
- python313Packages.faster-whisper.dist
- python313Packages.insightface
- python313Packages.insightface.dist
- python313Packages.piper-phonemize
- python313Packages.piper-phonemize.dist
- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist

  :white_check_mark: 31 packages built:

- deface
- deface.dist
- maa-assistant-arknights
- maa-cli
- onnxruntime
- onnxruntime.dev
- onnxruntime.dist
- openseeface
- python312Packages.chromadb
- python312Packages.chromadb.dist
- python312Packages.faster-whisper
- python312Packages.faster-whisper.dist
- python312Packages.langchain-chroma
- python312Packages.langchain-chroma.dist
- python312Packages.onnxruntime
- python312Packages.onnxruntime.dist
- python312Packages.pysilero-vad
- python312Packages.pysilero-vad.dist
- python312Packages.rapidocr-onnxruntime
- python312Packages.rapidocr-onnxruntime.dist
- python312Packages.unstructured-inference
- python312Packages.unstructured-inference.dist
- python313Packages.magika
- python313Packages.magika.dist
- python313Packages.onnxruntime
- python313Packages.onnxruntime.dist
- python313Packages.pysilero-vad
- python313Packages.pysilero-vad.dist
- unstructured-api
- wyoming-faster-whisper
- wyoming-faster-whisper.dist

---
### `aarch64-darwin`

  :fast_forward: 14 packages marked as broken and skipped:

- private-gpt
- private-gpt.dist
- python312Packages.llama-index
- python312Packages.llama-index-cli
- python312Packages.llama-index-cli.dist
- python312Packages.llama-index-vector-stores-chroma
- python312Packages.llama-index-vector-stores-chroma.dist
- python312Packages.llama-index.dist
- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist
- python312Packages.tf2onnx
- python312Packages.tf2onnx.dist

  :x: 22 packages failed to build:

- magika (python312Packages.magika)
- magika.dist (python312Packages.magika.dist)
- open-webui
- open-webui.dist
- piper-phonemize
- piper-tts
- python312Packages.fastembed
- python312Packages.fastembed.dist
- python312Packages.insightface
- python312Packages.insightface.dist
- python312Packages.piper-phonemize
- python312Packages.piper-phonemize.dist
- python313Packages.fastembed
- python313Packages.fastembed.dist
- python313Packages.insightface
- python313Packages.insightface.dist
- python313Packages.piper-phonemize
- python313Packages.piper-phonemize.dist
- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist
- whisper-ctranslate2
- whisper-ctranslate2.dist

  :white_check_mark: 33 packages built:

- deface
- deface.dist
- maa-assistant-arknights
- maa-cli
- onnxruntime
- onnxruntime.dev
- onnxruntime.dist
- openseeface
- python312Packages.chromadb
- python312Packages.chromadb.dist
- python312Packages.faster-whisper
- python312Packages.faster-whisper.dist
- python312Packages.langchain-chroma
- python312Packages.langchain-chroma.dist
- python312Packages.onnxruntime
- python312Packages.onnxruntime.dist
- python312Packages.pysilero-vad
- python312Packages.pysilero-vad.dist
- python312Packages.rapidocr-onnxruntime
- python312Packages.rapidocr-onnxruntime.dist
- python312Packages.unstructured-inference
- python312Packages.unstructured-inference.dist
- python313Packages.faster-whisper
- python313Packages.faster-whisper.dist
- python313Packages.magika
- python313Packages.magika.dist
- python313Packages.onnxruntime
- python313Packages.onnxruntime.dist
- python313Packages.pysilero-vad
- python313Packages.pysilero-vad.dist
- unstructured-api
- wyoming-faster-whisper
- wyoming-faster-whisper.dist
