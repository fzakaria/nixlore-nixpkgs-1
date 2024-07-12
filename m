From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: 1.16.3 -> 1.18.1
Date: Fri, 12 Jul 2024 01:56:38 +0000
Message-ID: <319880.c2224276903@nixpkgs.nixlore.dev>
In-Reply-To: <319880@nixpkgs.nixlore.dev>
References: <319880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319880#issuecomment-2224276903
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 319880` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages marked as broken and skipped:

- open-webui
- open-webui.dist
- piper-train
- piper-train.dist
- python311Packages.tf2onnx
- python311Packages.tf2onnx.dist
- python312Packages.faster-whisper
- python312Packages.faster-whisper.dist
- whisper-ctranslate2
- whisper-ctranslate2.dist
- wyoming-faster-whisper
- wyoming-faster-whisper.dist

  13 packages failed to build:

- opencomposite-helper
- python311Packages.chromadb
- python311Packages.chromadb.dist
- python311Packages.langchain-chroma
- python311Packages.langchain-chroma.dist
- python311Packages.mmcv
- python311Packages.mmcv.dist
- python312Packages.chromadb
- python312Packages.chromadb.dist
- python312Packages.langchain-chroma
- python312Packages.langchain-chroma.dist
- python312Packages.mmcv
- python312Packages.mmcv.dist

  45 packages built:

- aitrack
- deface
- deface.dist
- envision
- livecaptions
- local-ai
- maa-assistant-arknights
- maa-cli
- magika (python312Packages.magika)
- magika.dist (python312Packages.magika.dist)
- monado
- obs-studio-plugins.obs-backgroundremoval
- onnxruntime
- onnxruntime.dev
- onnxruntime.dist
- piper-phonemize
- piper-tts
- python311Packages.fastembed
- python311Packages.fastembed.dist
- python311Packages.faster-whisper
- python311Packages.faster-whisper.dist
- python311Packages.insightface
- python311Packages.insightface.dist
- python311Packages.magika
- python311Packages.magika.dist
- python311Packages.onnxruntime
- python311Packages.onnxruntime.dist
- python311Packages.piper-phonemize
- python311Packages.piper-phonemize.dist
- python311Packages.pysilero-vad
- python311Packages.pysilero-vad.dist
- python311Packages.rapidocr-onnxruntime
- python311Packages.rapidocr-onnxruntime.dist
- python312Packages.fastembed
- python312Packages.fastembed.dist
- python312Packages.insightface
- python312Packages.insightface.dist
- python312Packages.onnxruntime
- python312Packages.onnxruntime.dist
- python312Packages.piper-phonemize
- python312Packages.piper-phonemize.dist
- python312Packages.pysilero-vad
- python312Packages.pysilero-vad.dist
- python312Packages.rapidocr-onnxruntime
- python312Packages.rapidocr-onnxruntime.dist
