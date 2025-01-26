From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.transformers: don't import torch.distributed on darwin
Date: Sun, 26 Jan 2025 05:02:49 +0000
Message-ID: <375117.c2614213501@nixpkgs.nixlore.dev>
In-Reply-To: <375117@nixpkgs.nixlore.dev>
References: <375117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375117#issuecomment-2614213501
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 375117`

---
### `aarch64-linux`

  :fast_forward: 14 packages marked as broken and skipped:

- khoj
- khoj.dist
- private-gpt
- private-gpt.dist
- python312Packages.haystack-ai
- python312Packages.haystack-ai.dist
- python312Packages.mamba-ssm
- python312Packages.mamba-ssm.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist
- python313Packages.haystack-ai
- python313Packages.haystack-ai.dist
- python313Packages.mamba-ssm
- python313Packages.mamba-ssm.dist

  :x: 32 packages failed to build:

- python312Packages.llama-index-embeddings-huggingface
- python312Packages.llama-index-embeddings-huggingface.dist
- python312Packages.llama-index-llms-openai-like
- python312Packages.llama-index-llms-openai-like.dist
- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.mmengine
- python312Packages.mmengine.dist
- python313Packages.accelerate
- python313Packages.accelerate.dist
- python313Packages.argos-translate-files
- python313Packages.argos-translate-files.dist
- python313Packages.argostranslate
- python313Packages.argostranslate.dist
- python313Packages.gradio
- python313Packages.gradio.dist
- python313Packages.k-diffusion
- python313Packages.k-diffusion.dist
- python313Packages.libretranslate
- python313Packages.libretranslate.dist
- python313Packages.manifest-ml
- python313Packages.manifest-ml.dist
- python313Packages.peft
- python313Packages.peft.dist
- python313Packages.sentence-transformers
- python313Packages.sentence-transformers.dist
- python313Packages.stanza
- python313Packages.stanza.dist
- python313Packages.translatehtml
- python313Packages.translatehtml.dist
- whisper-ctranslate2
- whisper-ctranslate2.dist

  :white_check_mark: 76 packages built:

- exo
- exo.dist
- libretranslate (python312Packages.libretranslate)
- libretranslate.dist (python312Packages.libretranslate.dist)
- mokuro
- mokuro.dist
- python312Packages.accelerate
- python312Packages.accelerate.dist
- python312Packages.argos-translate-files
- python312Packages.argos-translate-files.dist
- python312Packages.argostranslate
- python312Packages.argostranslate.dist
- python312Packages.colbert-ai
- python312Packages.colbert-ai.dist
- python312Packages.ctranslate2
- python312Packages.ctranslate2.dist
- python312Packages.dalle-mini
- python312Packages.dalle-mini.dist
- python312Packages.faster-whisper
- python312Packages.faster-whisper.dist
- python312Packages.gradio
- python312Packages.gradio.dist
- python312Packages.k-diffusion
- python312Packages.k-diffusion.dist
- python312Packages.langchain-huggingface
- python312Packages.langchain-huggingface.dist
- python312Packages.manga-ocr
- python312Packages.manga-ocr.dist
- python312Packages.manifest-ml
- python312Packages.manifest-ml.dist
- python312Packages.open-clip-torch
- python312Packages.open-clip-torch.dist
- python312Packages.optimum
- python312Packages.optimum.dist
- python312Packages.outlines
- python312Packages.outlines.dist
- python312Packages.peft
- python312Packages.peft.dist
- python312Packages.sentence-transformers
- python312Packages.sentence-transformers.dist
- python312Packages.spacy-transformers
- python312Packages.spacy-transformers.dist
- python312Packages.stanza
- python312Packages.stanza.dist
- python312Packages.tinygrad
- python312Packages.tinygrad.dist
- python312Packages.torchinfo
- python312Packages.torchinfo.dist
- python312Packages.transformers
- python312Packages.transformers.dist
- python312Packages.translatehtml
- python312Packages.translatehtml.dist
- python312Packages.txtai
- python312Packages.txtai.dist
- python312Packages.vqgan-jax
- python312Packages.vqgan-jax.dist
- python313Packages.colbert-ai
- python313Packages.colbert-ai.dist
- python313Packages.ctranslate2
- python313Packages.ctranslate2.dist
- python313Packages.faster-whisper
- python313Packages.faster-whisper.dist
- python313Packages.open-clip-torch
- python313Packages.open-clip-torch.dist
- python313Packages.optimum
- python313Packages.optimum.dist
- python313Packages.torchinfo
- python313Packages.torchinfo.dist
- python313Packages.transformers
- python313Packages.transformers.dist
- rclip
- rclip.dist
- tts
- tts.dist
- wyoming-faster-whisper
- wyoming-faster-whisper.dist

---
### `x86_64-darwin`

  :fast_forward: 34 packages marked as broken and skipped:

- khoj
- khoj.dist
- libretranslate
- libretranslate.dist
- python312Packages.argos-translate-files
- python312Packages.argos-translate-files.dist
- python312Packages.argostranslate
- python312Packages.argostranslate.dist
- python312Packages.haystack-ai
- python312Packages.haystack-ai.dist
- python312Packages.libretranslate
- python312Packages.libretranslate.dist
- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.mmengine
- python312Packages.mmengine.dist
- python312Packages.open-clip-torch
- python312Packages.open-clip-torch.dist
- python312Packages.translatehtml
- python312Packages.translatehtml.dist
- python313Packages.argos-translate-files
- python313Packages.argos-translate-files.dist
- python313Packages.argostranslate
- python313Packages.argostranslate.dist
- python313Packages.haystack-ai
- python313Packages.haystack-ai.dist
- python313Packages.libretranslate
- python313Packages.libretranslate.dist
- python313Packages.open-clip-torch
- python313Packages.open-clip-torch.dist
- python313Packages.translatehtml
- python313Packages.translatehtml.dist
- rclip
- rclip.dist

  :x: 30 packages failed to build:

- private-gpt
- private-gpt.dist
- python312Packages.gradio
- python312Packages.gradio.dist
- python312Packages.llama-index-embeddings-huggingface
- python312Packages.llama-index-embeddings-huggingface.dist
- python312Packages.llama-index-llms-openai-like
- python312Packages.llama-index-llms-openai-like.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist
- python312Packages.spacy-transformers
- python312Packages.spacy-transformers.dist
- python312Packages.txtai
- python312Packages.txtai.dist
- python313Packages.accelerate
- python313Packages.accelerate.dist
- python313Packages.gradio
- python313Packages.gradio.dist
- python313Packages.k-diffusion
- python313Packages.k-diffusion.dist
- python313Packages.manifest-ml
- python313Packages.manifest-ml.dist
- python313Packages.peft
- python313Packages.peft.dist
- python313Packages.sentence-transformers
- python313Packages.sentence-transformers.dist
- python313Packages.stanza
- python313Packages.stanza.dist
- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist

  :white_check_mark: 51 packages built:

- mokuro
- mokuro.dist
- open-webui
- open-webui.dist
- python312Packages.accelerate
- python312Packages.accelerate.dist
- python312Packages.colbert-ai
- python312Packages.colbert-ai.dist
- python312Packages.ctranslate2
- python312Packages.ctranslate2.dist
- python312Packages.faster-whisper
- python312Packages.faster-whisper.dist
- python312Packages.k-diffusion
- python312Packages.k-diffusion.dist
- python312Packages.langchain-huggingface
- python312Packages.langchain-huggingface.dist
- python312Packages.manga-ocr
- python312Packages.manga-ocr.dist
- python312Packages.manifest-ml
- python312Packages.manifest-ml.dist
- python312Packages.optimum
- python312Packages.optimum.dist
- python312Packages.outlines
- python312Packages.outlines.dist
- python312Packages.peft
- python312Packages.peft.dist
- python312Packages.sentence-transformers
- python312Packages.sentence-transformers.dist
- python312Packages.stanza
- python312Packages.stanza.dist
- python312Packages.torchinfo
- python312Packages.torchinfo.dist
- python312Packages.transformers
- python312Packages.transformers.dist
- python312Packages.unstructured-inference
- python312Packages.unstructured-inference.dist
- python313Packages.colbert-ai
- python313Packages.colbert-ai.dist
- python313Packages.ctranslate2
- python313Packages.ctranslate2.dist
- python313Packages.faster-whisper
- python313Packages.faster-whisper.dist
- python313Packages.optimum
- python313Packages.optimum.dist
- python313Packages.torchinfo
- python313Packages.torchinfo.dist
- python313Packages.transformers
- python313Packages.transformers.dist
- unstructured-api
- wyoming-faster-whisper
- wyoming-faster-whisper.dist

---
### `aarch64-darwin`

  :fast_forward: 10 packages marked as broken and skipped:

- khoj
- khoj.dist
- python312Packages.haystack-ai
- python312Packages.haystack-ai.dist
- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.mmengine
- python312Packages.mmengine.dist
- python313Packages.haystack-ai
- python313Packages.haystack-ai.dist

  :x: 40 packages failed to build:

- private-gpt
- private-gpt.dist
- python312Packages.dalle-mini
- python312Packages.dalle-mini.dist
- python312Packages.gradio
- python312Packages.gradio.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist
- python312Packages.txtai
- python312Packages.txtai.dist
- python312Packages.vqgan-jax
- python312Packages.vqgan-jax.dist
- python313Packages.accelerate
- python313Packages.accelerate.dist
- python313Packages.argos-translate-files
- python313Packages.argos-translate-files.dist
- python313Packages.argostranslate
- python313Packages.argostranslate.dist
- python313Packages.gradio
- python313Packages.gradio.dist
- python313Packages.k-diffusion
- python313Packages.k-diffusion.dist
- python313Packages.libretranslate
- python313Packages.libretranslate.dist
- python313Packages.manifest-ml
- python313Packages.manifest-ml.dist
- python313Packages.peft
- python313Packages.peft.dist
- python313Packages.sentence-transformers
- python313Packages.sentence-transformers.dist
- python313Packages.stanza
- python313Packages.stanza.dist
- python313Packages.translatehtml
- python313Packages.translatehtml.dist
- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist
- tts
- tts.dist
- whisper-ctranslate2
- whisper-ctranslate2.dist

  :white_check_mark: 71 packages built:

- libretranslate (python312Packages.libretranslate)
- libretranslate.dist (python312Packages.libretranslate.dist)
- mokuro
- mokuro.dist
- open-webui
- open-webui.dist
- python312Packages.accelerate
- python312Packages.accelerate.dist
- python312Packages.argos-translate-files
- python312Packages.argos-translate-files.dist
- python312Packages.argostranslate
- python312Packages.argostranslate.dist
- python312Packages.colbert-ai
- python312Packages.colbert-ai.dist
- python312Packages.ctranslate2
- python312Packages.ctranslate2.dist
- python312Packages.faster-whisper
- python312Packages.faster-whisper.dist
- python312Packages.k-diffusion
- python312Packages.k-diffusion.dist
- python312Packages.langchain-huggingface
- python312Packages.langchain-huggingface.dist
- python312Packages.llama-index-embeddings-huggingface
- python312Packages.llama-index-embeddings-huggingface.dist
- python312Packages.llama-index-llms-openai-like
- python312Packages.llama-index-llms-openai-like.dist
- python312Packages.manga-ocr
- python312Packages.manga-ocr.dist
- python312Packages.manifest-ml
- python312Packages.manifest-ml.dist
- python312Packages.open-clip-torch
- python312Packages.open-clip-torch.dist
- python312Packages.optimum
- python312Packages.optimum.dist
- python312Packages.outlines
- python312Packages.outlines.dist
- python312Packages.peft
- python312Packages.peft.dist
- python312Packages.sentence-transformers
- python312Packages.sentence-transformers.dist
- python312Packages.spacy-transformers
- python312Packages.spacy-transformers.dist
- python312Packages.stanza
- python312Packages.stanza.dist
- python312Packages.torchinfo
- python312Packages.torchinfo.dist
- python312Packages.transformers
- python312Packages.transformers.dist
- python312Packages.translatehtml
- python312Packages.translatehtml.dist
- python312Packages.unstructured-inference
- python312Packages.unstructured-inference.dist
- python313Packages.colbert-ai
- python313Packages.colbert-ai.dist
- python313Packages.ctranslate2
- python313Packages.ctranslate2.dist
- python313Packages.faster-whisper
- python313Packages.faster-whisper.dist
- python313Packages.open-clip-torch
- python313Packages.open-clip-torch.dist
- python313Packages.optimum
- python313Packages.optimum.dist
- python313Packages.torchinfo
- python313Packages.torchinfo.dist
- python313Packages.transformers
- python313Packages.transformers.dist
- rclip
- rclip.dist
- unstructured-api
- wyoming-faster-whisper
- wyoming-faster-whisper.dist
