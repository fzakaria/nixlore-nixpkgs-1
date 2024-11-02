From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.accelerate: Bump version 1.0.0 -> 1.1.0 and fix few things
Date: Sat, 02 Nov 2024 21:52:13 +0000
Message-ID: <353184.c2453173100@nixpkgs.nixlore.dev>
In-Reply-To: <353184@nixpkgs.nixlore.dev>
References: <353184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353184#issuecomment-2453173100
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 353184`

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- khoj
- khoj.dist
- tts
- tts.dist

  :x: 18 packages failed to build:

- openllm
- openllm.dist
- private-gpt
- private-gpt.dist
- python311Packages.cltk
- python311Packages.cltk.dist
- python311Packages.k-diffusion
- python311Packages.k-diffusion.dist
- python311Packages.llama-index-embeddings-huggingface
- python311Packages.llama-index-embeddings-huggingface.dist
- python311Packages.private-gpt
- python311Packages.private-gpt.dist
- python311Packages.txtai
- python311Packages.txtai.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist
- python312Packages.txtai
- python312Packages.txtai.dist

  :white_check_mark: 46 packages built:

- libretranslate (python312Packages.libretranslate)
- libretranslate.dist (python312Packages.libretranslate.dist)
- open-webui
- open-webui.dist
- python311Packages.accelerate
- python311Packages.accelerate.dist
- python311Packages.argos-translate-files
- python311Packages.argos-translate-files.dist
- python311Packages.argostranslate
- python311Packages.argostranslate.dist
- python311Packages.langchain-huggingface
- python311Packages.langchain-huggingface.dist
- python311Packages.libretranslate
- python311Packages.libretranslate.dist
- python311Packages.manifest-ml
- python311Packages.manifest-ml.dist
- python311Packages.peft
- python311Packages.peft.dist
- python311Packages.sentence-transformers
- python311Packages.sentence-transformers.dist
- python311Packages.stanza
- python311Packages.stanza.dist
- python311Packages.translatehtml
- python311Packages.translatehtml.dist
- python312Packages.accelerate
- python312Packages.accelerate.dist
- python312Packages.argos-translate-files
- python312Packages.argos-translate-files.dist
- python312Packages.argostranslate
- python312Packages.argostranslate.dist
- python312Packages.k-diffusion
- python312Packages.k-diffusion.dist
- python312Packages.langchain-huggingface
- python312Packages.langchain-huggingface.dist
- python312Packages.llama-index-embeddings-huggingface
- python312Packages.llama-index-embeddings-huggingface.dist
- python312Packages.manifest-ml
- python312Packages.manifest-ml.dist
- python312Packages.peft
- python312Packages.peft.dist
- python312Packages.sentence-transformers
- python312Packages.sentence-transformers.dist
- python312Packages.stanza
- python312Packages.stanza.dist
- python312Packages.translatehtml
- python312Packages.translatehtml.dist

---
### `aarch64-linux`

  :fast_forward: 12 packages marked as broken and skipped:

- khoj
- khoj.dist
- open-webui
- open-webui.dist
- private-gpt
- private-gpt.dist
- python311Packages.private-gpt
- python311Packages.private-gpt.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist
- tts
- tts.dist

  :x: 6 packages failed to build:

- openllm
- openllm.dist
- python311Packages.txtai
- python311Packages.txtai.dist
- python312Packages.txtai
- python312Packages.txtai.dist

  :white_check_mark: 50 packages built:

- libretranslate (python312Packages.libretranslate)
- libretranslate.dist (python312Packages.libretranslate.dist)
- python311Packages.accelerate
- python311Packages.accelerate.dist
- python311Packages.argos-translate-files
- python311Packages.argos-translate-files.dist
- python311Packages.argostranslate
- python311Packages.argostranslate.dist
- python311Packages.cltk
- python311Packages.cltk.dist
- python311Packages.k-diffusion
- python311Packages.k-diffusion.dist
- python311Packages.langchain-huggingface
- python311Packages.langchain-huggingface.dist
- python311Packages.libretranslate
- python311Packages.libretranslate.dist
- python311Packages.llama-index-embeddings-huggingface
- python311Packages.llama-index-embeddings-huggingface.dist
- python311Packages.manifest-ml
- python311Packages.manifest-ml.dist
- python311Packages.peft
- python311Packages.peft.dist
- python311Packages.sentence-transformers
- python311Packages.sentence-transformers.dist
- python311Packages.stanza
- python311Packages.stanza.dist
- python311Packages.translatehtml
- python311Packages.translatehtml.dist
- python312Packages.accelerate
- python312Packages.accelerate.dist
- python312Packages.argos-translate-files
- python312Packages.argos-translate-files.dist
- python312Packages.argostranslate
- python312Packages.argostranslate.dist
- python312Packages.k-diffusion
- python312Packages.k-diffusion.dist
- python312Packages.langchain-huggingface
- python312Packages.langchain-huggingface.dist
- python312Packages.llama-index-embeddings-huggingface
- python312Packages.llama-index-embeddings-huggingface.dist
- python312Packages.manifest-ml
- python312Packages.manifest-ml.dist
- python312Packages.peft
- python312Packages.peft.dist
- python312Packages.sentence-transformers
- python312Packages.sentence-transformers.dist
- python312Packages.stanza
- python312Packages.stanza.dist
- python312Packages.translatehtml
- python312Packages.translatehtml.dist

---
### `x86_64-darwin`

  :fast_forward: 50 packages marked as broken and skipped:

- khoj
- khoj.dist
- libretranslate
- libretranslate.dist
- open-webui
- open-webui.dist
- private-gpt
- private-gpt.dist
- python311Packages.argos-translate-files
- python311Packages.argos-translate-files.dist
- python311Packages.argostranslate
- python311Packages.argostranslate.dist
- python311Packages.langchain-huggingface
- python311Packages.langchain-huggingface.dist
- python311Packages.libretranslate
- python311Packages.libretranslate.dist
- python311Packages.llama-index-embeddings-huggingface
- python311Packages.llama-index-embeddings-huggingface.dist
- python311Packages.manifest-ml
- python311Packages.manifest-ml.dist
- python311Packages.private-gpt
- python311Packages.private-gpt.dist
- python311Packages.sentence-transformers
- python311Packages.sentence-transformers.dist
- python311Packages.translatehtml
- python311Packages.translatehtml.dist
- python311Packages.txtai
- python311Packages.txtai.dist
- python312Packages.argos-translate-files
- python312Packages.argos-translate-files.dist
- python312Packages.argostranslate
- python312Packages.argostranslate.dist
- python312Packages.k-diffusion
- python312Packages.k-diffusion.dist
- python312Packages.langchain-huggingface
- python312Packages.langchain-huggingface.dist
- python312Packages.libretranslate
- python312Packages.libretranslate.dist
- python312Packages.llama-index-embeddings-huggingface
- python312Packages.llama-index-embeddings-huggingface.dist
- python312Packages.manifest-ml
- python312Packages.manifest-ml.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist
- python312Packages.sentence-transformers
- python312Packages.sentence-transformers.dist
- python312Packages.translatehtml
- python312Packages.translatehtml.dist
- python312Packages.txtai
- python312Packages.txtai.dist

  :x: 6 packages failed to build:

- openllm
- openllm.dist
- python311Packages.cltk
- python311Packages.cltk.dist
- python311Packages.k-diffusion
- python311Packages.k-diffusion.dist

  :white_check_mark: 12 packages built:

- python311Packages.accelerate
- python311Packages.accelerate.dist
- python311Packages.peft
- python311Packages.peft.dist
- python311Packages.stanza
- python311Packages.stanza.dist
- python312Packages.accelerate
- python312Packages.accelerate.dist
- python312Packages.peft
- python312Packages.peft.dist
- python312Packages.stanza
- python312Packages.stanza.dist

---
### `aarch64-darwin`

  :fast_forward: 28 packages marked as broken and skipped:

- khoj
- khoj.dist
- libretranslate
- libretranslate.dist
- open-webui
- open-webui.dist
- private-gpt
- private-gpt.dist
- python311Packages.cltk
- python311Packages.cltk.dist
- python311Packages.k-diffusion
- python311Packages.k-diffusion.dist
- python311Packages.libretranslate
- python311Packages.libretranslate.dist
- python311Packages.llama-index-embeddings-huggingface
- python311Packages.llama-index-embeddings-huggingface.dist
- python311Packages.private-gpt
- python311Packages.private-gpt.dist
- python312Packages.k-diffusion
- python312Packages.k-diffusion.dist
- python312Packages.libretranslate
- python312Packages.libretranslate.dist
- python312Packages.llama-index-embeddings-huggingface
- python312Packages.llama-index-embeddings-huggingface.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist
- tts
- tts.dist

  :x: 6 packages failed to build:

- openllm
- openllm.dist
- python311Packages.txtai
- python311Packages.txtai.dist
- python312Packages.txtai
- python312Packages.txtai.dist

  :white_check_mark: 36 packages built:

- python311Packages.accelerate
- python311Packages.accelerate.dist
- python311Packages.argos-translate-files
- python311Packages.argos-translate-files.dist
- python311Packages.argostranslate
- python311Packages.argostranslate.dist
- python311Packages.langchain-huggingface
- python311Packages.langchain-huggingface.dist
- python311Packages.manifest-ml
- python311Packages.manifest-ml.dist
- python311Packages.peft
- python311Packages.peft.dist
- python311Packages.sentence-transformers
- python311Packages.sentence-transformers.dist
- python311Packages.stanza
- python311Packages.stanza.dist
- python311Packages.translatehtml
- python311Packages.translatehtml.dist
- python312Packages.accelerate
- python312Packages.accelerate.dist
- python312Packages.argos-translate-files
- python312Packages.argos-translate-files.dist
- python312Packages.argostranslate
- python312Packages.argostranslate.dist
- python312Packages.langchain-huggingface
- python312Packages.langchain-huggingface.dist
- python312Packages.manifest-ml
- python312Packages.manifest-ml.dist
- python312Packages.peft
- python312Packages.peft.dist
- python312Packages.sentence-transformers
- python312Packages.sentence-transformers.dist
- python312Packages.stanza
- python312Packages.stanza.dist
- python312Packages.translatehtml
- python312Packages.translatehtml.dist
