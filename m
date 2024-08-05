From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.safetensors: 0.4.3 -> 0.4.4
Date: Mon, 05 Aug 2024 14:35:48 +0000
Message-ID: <332487.c2269232632@nixpkgs.nixlore.dev>
In-Reply-To: <332487@nixpkgs.nixlore.dev>
References: <332487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332487#issuecomment-2269232632
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 332487` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages marked as broken and skipped:

- khoj
- khoj.dist
- python311Packages.haystack-ai
- python311Packages.haystack-ai.dist
- python311Packages.openllm
- python311Packages.openllm.dist
- python312Packages.haystack-ai
- python312Packages.haystack-ai.dist
- python312Packages.openllm
- python312Packages.openllm.dist
- python312Packages.txtai
- python312Packages.txtai.dist

  12 packages failed to build:

- open-webui
- open-webui.dist
- python311Packages.k-diffusion
- python311Packages.k-diffusion.dist
- python311Packages.private-gpt
- python311Packages.private-gpt.dist
- python311Packages.tinygrad
- python311Packages.tinygrad.dist
- python311Packages.vllm
- python311Packages.vllm.dist
- python312Packages.vllm
- python312Packages.vllm.dist

  128 packages built:

- libretranslate (python312Packages.libretranslate)
- libretranslate.dist (python312Packages.libretranslate.dist)
- mokuro
- mokuro.dist
- python311Packages.accelerate
- python311Packages.accelerate.dist
- python311Packages.argos-translate-files
- python311Packages.argos-translate-files.dist
- python311Packages.argostranslate
- python311Packages.argostranslate.dist
- python311Packages.cleanlab
- python311Packages.cleanlab.dist
- python311Packages.ctranslate2
- python311Packages.ctranslate2.dist
- python311Packages.dalle-mini
- python311Packages.dalle-mini.dist
- python311Packages.diffusers
- python311Packages.diffusers.dist
- python311Packages.effdet
- python311Packages.effdet.dist
- python311Packages.faster-whisper
- python311Packages.faster-whisper.dist
- python311Packages.gradio
- python311Packages.gradio-client
- python311Packages.gradio-client.dist
- python311Packages.gradio-pdf
- python311Packages.gradio-pdf.dist
- python311Packages.gradio.dist
- python311Packages.langchain-huggingface
- python311Packages.langchain-huggingface.dist
- python311Packages.libretranslate
- python311Packages.libretranslate.dist
- python311Packages.llama-index-embeddings-huggingface
- python311Packages.llama-index-embeddings-huggingface.dist
- python311Packages.llama-index-llms-openai-like
- python311Packages.llama-index-llms-openai-like.dist
- python311Packages.manga-ocr
- python311Packages.manga-ocr.dist
- python311Packages.manifest-ml
- python311Packages.manifest-ml.dist
- python311Packages.open-clip-torch
- python311Packages.open-clip-torch.dist
- python311Packages.optimum
- python311Packages.optimum.dist
- python311Packages.outlines
- python311Packages.outlines.dist
- python311Packages.peft
- python311Packages.peft.dist
- python311Packages.safetensors
- python311Packages.safetensors.dist
- python311Packages.sentence-transformers
- python311Packages.sentence-transformers.dist
- python311Packages.skorch
- python311Packages.skorch.dist
- python311Packages.spacy-transformers
- python311Packages.spacy-transformers.dist
- python311Packages.stanza
- python311Packages.stanza.dist
- python311Packages.timm
- python311Packages.timm.dist
- python311Packages.torchinfo
- python311Packages.torchinfo.dist
- python311Packages.transformers
- python311Packages.transformers.dist
- python311Packages.translatehtml
- python311Packages.translatehtml.dist
- python311Packages.txtai
- python311Packages.txtai.dist
- python311Packages.vqgan-jax
- python311Packages.vqgan-jax.dist
- python312Packages.accelerate
- python312Packages.accelerate.dist
- python312Packages.argos-translate-files
- python312Packages.argos-translate-files.dist
- python312Packages.argostranslate
- python312Packages.argostranslate.dist
- python312Packages.ctranslate2
- python312Packages.ctranslate2.dist
- python312Packages.diffusers
- python312Packages.diffusers.dist
- python312Packages.effdet
- python312Packages.effdet.dist
- python312Packages.faster-whisper
- python312Packages.faster-whisper.dist
- python312Packages.gradio
- python312Packages.gradio-client
- python312Packages.gradio-client.dist
- python312Packages.gradio-pdf
- python312Packages.gradio-pdf.dist
- python312Packages.gradio.dist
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
- python312Packages.tinygrad
- python312Packages.tinygrad.dist
- python312Packages.torchinfo
- python312Packages.torchinfo.dist
- python312Packages.transformers
- python312Packages.transformers.dist
- python312Packages.translatehtml
- python312Packages.translatehtml.dist
- rclip
- rclip.dist
- whisper-ctranslate2
- whisper-ctranslate2.dist
- wyoming-faster-whisper
- wyoming-faster-whisper.dist
