From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.safetensors: 0.5.0 -> 0.5.2
Date: Thu, 09 Jan 2025 11:26:37 +0000
Message-ID: <371749.c2579908663@nixpkgs.nixlore.dev>
In-Reply-To: <371749@nixpkgs.nixlore.dev>
References: <371749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371749#issuecomment-2579908663
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 371749`

---
### `x86_64-linux`

  :fast_forward: 8 packages marked as broken and skipped:

- khoj
- khoj.dist
- python312Packages.haystack-ai
- python312Packages.haystack-ai.dist
- python312Packages.mamba-ssm
- python312Packages.mamba-ssm.dist
- python312Packages.vllm
- python312Packages.vllm.dist

  :x: 10 packages failed to build:

- private-gpt
- private-gpt.dist
- python312Packages.cleanlab
- python312Packages.cleanlab.dist
- python312Packages.gradio
- python312Packages.gradio.dist
- python312Packages.outlines
- python312Packages.outlines.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist

  :white_check_mark: 87 packages built:

- exo
- exo.dist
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
- python312Packages.dalle-mini
- python312Packages.dalle-mini.dist
- python312Packages.diffusers
- python312Packages.diffusers.dist
- python312Packages.effdet
- python312Packages.effdet.dist
- python312Packages.faster-whisper
- python312Packages.faster-whisper.dist
- python312Packages.gradio-client
- python312Packages.gradio-client.dist
- python312Packages.gradio-pdf
- python312Packages.gradio-pdf.dist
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
- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.mmengine
- python312Packages.mmengine.dist
- python312Packages.open-clip-torch
- python312Packages.open-clip-torch.dist
- python312Packages.optimum
- python312Packages.optimum.dist
- python312Packages.peft
- python312Packages.peft.dist
- python312Packages.safetensors
- python312Packages.safetensors.dist
- python312Packages.sentence-transformers
- python312Packages.sentence-transformers.dist
- python312Packages.skorch
- python312Packages.skorch.dist
- python312Packages.spacy-transformers
- python312Packages.spacy-transformers.dist
- python312Packages.stanza
- python312Packages.stanza.dist
- python312Packages.timm
- python312Packages.timm.dist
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
- python312Packages.unstructured-inference
- python312Packages.unstructured-inference.dist
- python312Packages.vqgan-jax
- python312Packages.vqgan-jax.dist
- rclip
- rclip.dist
- tts
- tts.dist
- unstructured-api
- whisper-ctranslate2
- whisper-ctranslate2.dist
- wyoming-faster-whisper
- wyoming-faster-whisper.dist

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
- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.mmengine
- python312Packages.mmengine.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist

  :x: 12 packages failed to build:

- python312Packages.cleanlab
- python312Packages.cleanlab.dist
- python312Packages.gradio
- python312Packages.gradio.dist
- python312Packages.llama-index-embeddings-huggingface
- python312Packages.llama-index-embeddings-huggingface.dist
- python312Packages.llama-index-llms-openai-like
- python312Packages.llama-index-llms-openai-like.dist
- python312Packages.outlines
- python312Packages.outlines.dist
- whisper-ctranslate2
- whisper-ctranslate2.dist

  :white_check_mark: 72 packages built:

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
- python312Packages.diffusers
- python312Packages.diffusers.dist
- python312Packages.effdet
- python312Packages.effdet.dist
- python312Packages.faster-whisper
- python312Packages.faster-whisper.dist
- python312Packages.gradio-client
- python312Packages.gradio-client.dist
- python312Packages.gradio-pdf
- python312Packages.gradio-pdf.dist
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
- python312Packages.peft
- python312Packages.peft.dist
- python312Packages.safetensors
- python312Packages.safetensors.dist
- python312Packages.sentence-transformers
- python312Packages.sentence-transformers.dist
- python312Packages.skorch
- python312Packages.skorch.dist
- python312Packages.spacy-transformers
- python312Packages.spacy-transformers.dist
- python312Packages.stanza
- python312Packages.stanza.dist
- python312Packages.timm
- python312Packages.timm.dist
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
- rclip
- rclip.dist
- tts
- tts.dist
- wyoming-faster-whisper
- wyoming-faster-whisper.dist

---
### `x86_64-darwin`

  :fast_forward: 22 packages marked as broken and skipped:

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
- rclip
- rclip.dist

  :x: 29 packages failed to build:

- mokuro
- mokuro.dist
- open-webui
- open-webui.dist
- private-gpt
- private-gpt.dist
- python312Packages.faster-whisper
- python312Packages.faster-whisper.dist
- python312Packages.gradio
- python312Packages.gradio.dist
- python312Packages.llama-index-embeddings-huggingface
- python312Packages.llama-index-embeddings-huggingface.dist
- python312Packages.llama-index-llms-openai-like
- python312Packages.llama-index-llms-openai-like.dist
- python312Packages.manga-ocr
- python312Packages.manga-ocr.dist
- python312Packages.outlines
- python312Packages.outlines.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist
- python312Packages.spacy-transformers
- python312Packages.spacy-transformers.dist
- python312Packages.txtai
- python312Packages.txtai.dist
- python312Packages.unstructured-inference
- python312Packages.unstructured-inference.dist
- unstructured-api
- wyoming-faster-whisper
- wyoming-faster-whisper.dist

  :white_check_mark: 38 packages built:

- python312Packages.accelerate
- python312Packages.accelerate.dist
- python312Packages.colbert-ai
- python312Packages.colbert-ai.dist
- python312Packages.ctranslate2
- python312Packages.ctranslate2.dist
- python312Packages.diffusers
- python312Packages.diffusers.dist
- python312Packages.effdet
- python312Packages.effdet.dist
- python312Packages.gradio-client
- python312Packages.gradio-client.dist
- python312Packages.gradio-pdf
- python312Packages.gradio-pdf.dist
- python312Packages.k-diffusion
- python312Packages.k-diffusion.dist
- python312Packages.langchain-huggingface
- python312Packages.langchain-huggingface.dist
- python312Packages.manifest-ml
- python312Packages.manifest-ml.dist
- python312Packages.optimum
- python312Packages.optimum.dist
- python312Packages.peft
- python312Packages.peft.dist
- python312Packages.safetensors
- python312Packages.safetensors.dist
- python312Packages.sentence-transformers
- python312Packages.sentence-transformers.dist
- python312Packages.skorch
- python312Packages.skorch.dist
- python312Packages.stanza
- python312Packages.stanza.dist
- python312Packages.timm
- python312Packages.timm.dist
- python312Packages.torchinfo
- python312Packages.torchinfo.dist
- python312Packages.transformers
- python312Packages.transformers.dist

---
### `aarch64-darwin`

  :fast_forward: 26 packages marked as broken and skipped:

- khoj
- khoj.dist
- private-gpt
- private-gpt.dist
- python312Packages.cleanlab
- python312Packages.cleanlab.dist
- python312Packages.dalle-mini
- python312Packages.dalle-mini.dist
- python312Packages.haystack-ai
- python312Packages.haystack-ai.dist
- python312Packages.k-diffusion
- python312Packages.k-diffusion.dist
- python312Packages.llama-index-embeddings-huggingface
- python312Packages.llama-index-embeddings-huggingface.dist
- python312Packages.llama-index-llms-openai-like
- python312Packages.llama-index-llms-openai-like.dist
- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.mmengine
- python312Packages.mmengine.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist
- python312Packages.spacy-transformers
- python312Packages.spacy-transformers.dist
- tts
- tts.dist

  :x: 25 packages failed to build:

- libretranslate (python312Packages.libretranslate)
- libretranslate.dist (python312Packages.libretranslate.dist)
- mokuro
- mokuro.dist
- open-webui
- open-webui.dist
- python312Packages.faster-whisper
- python312Packages.faster-whisper.dist
- python312Packages.gradio
- python312Packages.gradio.dist
- python312Packages.manga-ocr
- python312Packages.manga-ocr.dist
- python312Packages.outlines
- python312Packages.outlines.dist
- python312Packages.txtai
- python312Packages.txtai.dist
- python312Packages.unstructured-inference
- python312Packages.unstructured-inference.dist
- python312Packages.vqgan-jax
- python312Packages.vqgan-jax.dist
- unstructured-api
- whisper-ctranslate2
- whisper-ctranslate2.dist
- wyoming-faster-whisper
- wyoming-faster-whisper.dist

  :white_check_mark: 46 packages built:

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
- python312Packages.diffusers
- python312Packages.diffusers.dist
- python312Packages.effdet
- python312Packages.effdet.dist
- python312Packages.gradio-client
- python312Packages.gradio-client.dist
- python312Packages.gradio-pdf
- python312Packages.gradio-pdf.dist
- python312Packages.langchain-huggingface
- python312Packages.langchain-huggingface.dist
- python312Packages.manifest-ml
- python312Packages.manifest-ml.dist
- python312Packages.open-clip-torch
- python312Packages.open-clip-torch.dist
- python312Packages.optimum
- python312Packages.optimum.dist
- python312Packages.peft
- python312Packages.peft.dist
- python312Packages.safetensors
- python312Packages.safetensors.dist
- python312Packages.sentence-transformers
- python312Packages.sentence-transformers.dist
- python312Packages.skorch
- python312Packages.skorch.dist
- python312Packages.stanza
- python312Packages.stanza.dist
- python312Packages.timm
- python312Packages.timm.dist
- python312Packages.torchinfo
- python312Packages.torchinfo.dist
- python312Packages.transformers
- python312Packages.transformers.dist
- python312Packages.translatehtml
- python312Packages.translatehtml.dist
- rclip
- rclip.dist
