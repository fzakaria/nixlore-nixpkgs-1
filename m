From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.huggingface-hub: 0.19.4 -> 0.20.2, python311Packages.transformers: 4.36.1 -> 4.36.2
Date: Sun, 14 Jan 2024 03:15:45 +0000
Message-ID: <273538.c1890833213@nixpkgs.nixlore.dev>
In-Reply-To: <273538@nixpkgs.nixlore.dev>
References: <273538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273538#issuecomment-1890833213
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 273538` at 14b2d595 run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  16 packages marked as broken and skipped:

- khoj
- libretranslate
- openai-whisper
- python311Packages.argos-translate-files
- python311Packages.argostranslate
- python311Packages.cleanlab
- python311Packages.ctranslate2
- python311Packages.farm-haystack
- python311Packages.faster-whisper
- python311Packages.libretranslate
- python311Packages.openai-whisper
- python311Packages.openllm
- python311Packages.translatehtml
- tts
- whisper-ctranslate2
- wyoming-faster-whisper

  10 packages failed to build:

- open-interpreter
- python311Packages.fastembed
- python311Packages.gradio
- python311Packages.gradio-client <https://gist.github.com/natsukium/a111099639f34dd50bcaec959a571bd6>
- python311Packages.gradio-pdf
- python311Packages.k-diffusion
- python311Packages.shap <https://gist.github.com/natsukium/a4fab0399cc8780ac5ce607f251e252b>
- python311Packages.spacy-transformers
- python311Packages.sudachipy
- rclip <https://gist.github.com/natsukium/25e3c048b3cfb9ab538acbf1dd0847b2>

  20 packages built successfully:

- python311Packages.accelerate
- python311Packages.anthropic
- python311Packages.datasets
- python311Packages.diffusers
- python311Packages.effdet
- python311Packages.evaluate
- python311Packages.huggingface-hub
- python311Packages.litellm
- python311Packages.manifest-ml
- python311Packages.open-clip-torch
- python311Packages.optimum
- python311Packages.peft
- python311Packages.sentence-transformers
- python311Packages.speechbrain
- python311Packages.stanza
- python311Packages.timm
- python311Packages.tokenizers
- python311Packages.torchinfo
- python311Packages.transformers
- python311Packages.txtai

--------

Result of `nixpkgs-review pr 273538` at 14b2d595 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- python311Packages.dm-sonnet
- python311Packages.farm-haystack
- python311Packages.openllm
- python311Packages.tensorflow-datasets

  16 packages failed to build:

- khoj
- libretranslate <https://gist.github.com/natsukium/46fb68124729ed262111cb9b8b567a24> (python311Packages.libretranslate)
- open-interpreter
- python311Packages.cleanlab <https://gist.github.com/natsukium/5789615a74e6250600f2f47d58b71b20>
- python311Packages.dalle-mini
- python311Packages.fastembed
- python311Packages.faster-whisper
- python311Packages.k-diffusion
- python311Packages.shap <https://gist.github.com/natsukium/0572cbe5000a69f802c74757ec3778b8>
- python311Packages.spacy-transformers
- python311Packages.sudachipy
- python311Packages.vqgan-jax
- rclip <https://gist.github.com/natsukium/2aa4c38b9ad98b78531247513da27f16>
- tts
- whisper-ctranslate2
- wyoming-faster-whisper <https://gist.github.com/natsukium/88d78ec0fdea92f20601ec5ec405a7ea>

  28 packages built successfully:

- openai-whisper (python311Packages.openai-whisper)
- python311Packages.accelerate
- python311Packages.anthropic
- python311Packages.argos-translate-files
- python311Packages.argostranslate
- python311Packages.ctranslate2
- python311Packages.datasets
- python311Packages.diffusers
- python311Packages.effdet
- python311Packages.evaluate
- python311Packages.gradio
- python311Packages.gradio-client
- python311Packages.gradio-pdf
- python311Packages.huggingface-hub
- python311Packages.litellm
- python311Packages.manifest-ml
- python311Packages.open-clip-torch
- python311Packages.optimum
- python311Packages.peft
- python311Packages.sentence-transformers
- python311Packages.speechbrain
- python311Packages.stanza
- python311Packages.timm
- python311Packages.tokenizers
- python311Packages.torchinfo
- python311Packages.transformers
- python311Packages.translatehtml
- python311Packages.txtai
