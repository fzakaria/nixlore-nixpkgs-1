From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.huggingface-hub: 0.21.3 -> 0.21.4
Date: Wed, 06 Mar 2024 17:01:15 +0000
Message-ID: <293786.c1981359727@nixpkgs.nixlore.dev>
In-Reply-To: <293786@nixpkgs.nixlore.dev>
References: <293786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293786#issuecomment-1981359727
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 293786` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  32 packages marked as broken and skipped:

- python311Packages.dm-sonnet
- python311Packages.dm-sonnet.dist
- python311Packages.farm-haystack
- python311Packages.farm-haystack.dist
- python311Packages.openllm
- python311Packages.openllm.dist
- python311Packages.tensorflow-datasets
- python311Packages.tensorflow-datasets.dist
- python311Packages.vllm
- python311Packages.vllm.dist
- python312Packages.accelerate
- python312Packages.accelerate.dist
- python312Packages.chromadb
- python312Packages.chromadb.dist
- python312Packages.fastembed
- python312Packages.fastembed.dist
- python312Packages.gradio-client
- python312Packages.gradio-client.dist
- python312Packages.gradio-pdf
- python312Packages.gradio-pdf.dist
- python312Packages.open-interpreter
- python312Packages.open-interpreter.dist
- python312Packages.optimum
- python312Packages.optimum.dist
- python312Packages.peft
- python312Packages.peft.dist
- python312Packages.stanza
- python312Packages.stanza.dist
- python312Packages.transformers
- python312Packages.transformers.dist
- python312Packages.txtai
- python312Packages.txtai.dist

  22 packages failed to build:

- khoj
- khoj.dist
- libretranslate (python311Packages.libretranslate)
- libretranslate.dist (python311Packages.libretranslate.dist)
- python311Packages.anthropic
- python311Packages.anthropic.dist
- python311Packages.cleanlab
- python311Packages.cleanlab.dist
- python312Packages.anthropic
- python312Packages.anthropic.dist
- python312Packages.datasets
- python312Packages.datasets.dist
- python312Packages.evaluate
- python312Packages.evaluate.dist
- python312Packages.litellm
- python312Packages.litellm.dist
- python312Packages.tokenizers
- python312Packages.tokenizers.dist
- tts
- tts.dist
- wyoming-faster-whisper
- wyoming-faster-whisper.dist

  86 packages built:

- open-interpreter (python311Packages.open-interpreter)
- open-interpreter.dist (python311Packages.open-interpreter.dist)
- openai-whisper (python311Packages.openai-whisper)
- openai-whisper.dist (python311Packages.openai-whisper.dist)
- python311Packages.accelerate
- python311Packages.accelerate.dist
- python311Packages.argos-translate-files
- python311Packages.argos-translate-files.dist
- python311Packages.argostranslate
- python311Packages.argostranslate.dist
- python311Packages.chromadb
- python311Packages.chromadb.dist
- python311Packages.ctranslate2
- python311Packages.ctranslate2.dist
- python311Packages.dalle-mini
- python311Packages.dalle-mini.dist
- python311Packages.datasets
- python311Packages.datasets.dist
- python311Packages.diffusers
- python311Packages.diffusers.dist
- python311Packages.effdet
- python311Packages.effdet.dist
- python311Packages.evaluate
- python311Packages.evaluate.dist
- python311Packages.fastembed
- python311Packages.fastembed.dist
- python311Packages.faster-whisper
- python311Packages.faster-whisper.dist
- python311Packages.gradio
- python311Packages.gradio-client
- python311Packages.gradio-client.dist
- python311Packages.gradio-pdf
- python311Packages.gradio-pdf.dist
- python311Packages.gradio.dist
- python311Packages.huggingface-hub
- python311Packages.huggingface-hub.dist
- python311Packages.k-diffusion
- python311Packages.k-diffusion.dist
- python311Packages.litellm
- python311Packages.litellm.dist
- python311Packages.llama-index
- python311Packages.llama-index-cli
- python311Packages.llama-index-cli.dist
- python311Packages.llama-index-vector-stores-chroma
- python311Packages.llama-index-vector-stores-chroma.dist
- python311Packages.llama-index.dist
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
- python311Packages.pyannote-audio
- python311Packages.pyannote-audio.dist
- python311Packages.sentence-transformers
- python311Packages.sentence-transformers.dist
- python311Packages.spacy-transformers
- python311Packages.spacy-transformers.dist
- python311Packages.speechbrain
- python311Packages.speechbrain.dist
- python311Packages.stanza
- python311Packages.stanza.dist
- python311Packages.timm
- python311Packages.timm.dist
- python311Packages.tokenizers
- python311Packages.tokenizers.dist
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
- python312Packages.huggingface-hub
- python312Packages.huggingface-hub.dist
- rclip
- rclip.dist
- whisper-ctranslate2
- whisper-ctranslate2.dist
