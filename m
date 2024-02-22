From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.transformers: 4.38.0 -> 4.38.1
Date: Thu, 22 Feb 2024 12:30:21 +0000
Message-ID: <290603.c1959360336@nixpkgs.nixlore.dev>
In-Reply-To: <290603@nixpkgs.nixlore.dev>
References: <290603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290603#issuecomment-1959360336
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 290603` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- python311Packages.farm-haystack
- python311Packages.farm-haystack.dist
- python311Packages.openllm
- python311Packages.openllm.dist
- python311Packages.vllm
- python311Packages.vllm.dist

  10 packages failed to build:

- khoj
- khoj.dist
- libretranslate (python311Packages.libretranslate)
- libretranslate.dist (python311Packages.libretranslate.dist)
- python311Packages.dalle-mini
- python311Packages.dalle-mini.dist
- python311Packages.vqgan-jax
- python311Packages.vqgan-jax.dist
- tts
- tts.dist

  46 packages built:

- openai-whisper (python311Packages.openai-whisper)
- openai-whisper.dist (python311Packages.openai-whisper.dist)
- python311Packages.accelerate
- python311Packages.accelerate.dist
- python311Packages.argos-translate-files
- python311Packages.argos-translate-files.dist
- python311Packages.argostranslate
- python311Packages.argostranslate.dist
- python311Packages.ctranslate2
- python311Packages.ctranslate2.dist
- python311Packages.diffusers
- python311Packages.diffusers.dist
- python311Packages.faster-whisper
- python311Packages.faster-whisper.dist
- python311Packages.gradio
- python311Packages.gradio.dist
- python311Packages.k-diffusion
- python311Packages.k-diffusion.dist
- python311Packages.manifest-ml
- python311Packages.manifest-ml.dist
- python311Packages.open-clip-torch
- python311Packages.open-clip-torch.dist
- python311Packages.optimum
- python311Packages.optimum.dist
- python311Packages.peft
- python311Packages.peft.dist
- python311Packages.sentence-transformers
- python311Packages.sentence-transformers.dist
- python311Packages.spacy-transformers
- python311Packages.spacy-transformers.dist
- python311Packages.stanza
- python311Packages.stanza.dist
- python311Packages.torchinfo
- python311Packages.torchinfo.dist
- python311Packages.transformers
- python311Packages.transformers.dist
- python311Packages.translatehtml
- python311Packages.translatehtml.dist
- python311Packages.txtai
- python311Packages.txtai.dist
- rclip
- rclip.dist
- whisper-ctranslate2
- whisper-ctranslate2.dist
- wyoming-faster-whisper
- wyoming-faster-whisper.dist
