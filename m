From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.huggingface-hub: 0.23.0 -> 0.23.1, python311Packages.transformers: 4.41.0 -> 4.41.1
Date: Wed, 22 May 2024 04:00:28 +0000
Message-ID: <313480.c2123822575@nixpkgs.nixlore.dev>
In-Reply-To: <313480@nixpkgs.nixlore.dev>
References: <313480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313480#issuecomment-2123822575
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 313480` at 309fc8a7 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  13 packages marked as broken and skipped:

- khoj
- python311Packages.dm-sonnet
- python311Packages.farm-haystack
- python311Packages.openllm
- python311Packages.tensorflow-datasets
- python311Packages.vllm
- python312Packages.argos-translate-files
- python312Packages.argostranslate
- python312Packages.ctranslate2
- python312Packages.farm-haystack
- python312Packages.faster-whisper
- python312Packages.translatehtml
- tts

  5 packages failed to build:

- python311Packages.cleanlab <https://gist.github.com/natsukium/67a9dfb9871bb21158b08c469faaa4ac>
- python311Packages.fastembed <https://gist.github.com/natsukium/51ff7c280bffe8d0745802887286ea47>
- python312Packages.fastembed <https://gist.github.com/natsukium/94d92ecc99703160312f20990258bcf9>
- python312Packages.tinygrad <https://gist.github.com/natsukium/3f824591278dba1cb40b5d7608d6bec3>
- python312Packages.txtai <https://gist.github.com/natsukium/53dedc51130467ef979e98ad4fcc1edf>

  96 packages built successfully:

- libretranslate (python311Packages.libretranslate)
- open-interpreter (python311Packages.open-interpreter)
- pentestgpt
- private-gpt
- python311Packages.accelerate
- python311Packages.anthropic
- python311Packages.argos-translate-files
- python311Packages.argostranslate
- python311Packages.chromadb
- python311Packages.cohere
- python311Packages.ctranslate2
- python311Packages.dalle-mini
- python311Packages.datasets
- python311Packages.diffusers
- python311Packages.effdet
- python311Packages.evaluate
- python311Packages.faster-whisper
- python311Packages.gradio
- python311Packages.gradio-client
- python311Packages.gradio-pdf
- python311Packages.huggingface-hub
- python311Packages.instructor
- python311Packages.k-diffusion
- python311Packages.langchain
- python311Packages.langchain-community
- python311Packages.langchain-core
- python311Packages.langchain-text-splitters
- python311Packages.langsmith
- python311Packages.litellm
- python311Packages.llama-index
- python311Packages.llama-index-cli
- python311Packages.llama-index-embeddings-huggingface
- python311Packages.llama-index-llms-openai-like
- python311Packages.llama-index-vector-stores-chroma
- python311Packages.manga-ocr
- python311Packages.manifest-ml
- python311Packages.open-clip-torch
- python311Packages.optimum
- python311Packages.outlines
- python311Packages.peft
- python311Packages.private-gpt
- python311Packages.pyannote-audio
- python311Packages.sentence-transformers
- python311Packages.spacy-transformers
- python311Packages.speechbrain
- python311Packages.stanza
- python311Packages.timm
- python311Packages.tinygrad
- python311Packages.tokenizers
- python311Packages.torchinfo
- python311Packages.transformers
- python311Packages.translatehtml
- python311Packages.txtai
- python311Packages.vqgan-jax
- python312Packages.accelerate
- python312Packages.anthropic
- python312Packages.chromadb
- python312Packages.cohere
- python312Packages.datasets
- python312Packages.diffusers
- python312Packages.effdet
- python312Packages.evaluate
- python312Packages.gradio
- python312Packages.gradio-client
- python312Packages.gradio-pdf
- python312Packages.huggingface-hub
- python312Packages.instructor
- python312Packages.langchain
- python312Packages.langchain-community
- python312Packages.langchain-core
- python312Packages.langchain-text-splitters
- python312Packages.langsmith
- python312Packages.litellm
- python312Packages.llama-index
- python312Packages.llama-index-cli
- python312Packages.llama-index-embeddings-huggingface
- python312Packages.llama-index-llms-openai-like
- python312Packages.llama-index-vector-stores-chroma
- python312Packages.manifest-ml
- python312Packages.open-clip-torch
- python312Packages.open-interpreter
- python312Packages.optimum
- python312Packages.outlines
- python312Packages.peft
- python312Packages.private-gpt
- python312Packages.sentence-transformers
- python312Packages.speechbrain
- python312Packages.stanza
- python312Packages.timm
- python312Packages.tokenizers
- python312Packages.torchinfo
- python312Packages.transformers
- rclip
- shell-gpt
- whisper-ctranslate2
- wyoming-faster-whisper
