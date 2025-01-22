From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.pydub: fix build
Date: Wed, 22 Jan 2025 03:35:16 +0000
Message-ID: <375715.c2606215277@nixpkgs.nixlore.dev>
In-Reply-To: <375715@nixpkgs.nixlore.dev>
References: <375715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375715#issuecomment-2606215277
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 375715`

---
### `aarch64-linux`

  :x: 15 packages failed to build:

- aider-chat (python312Packages.aider-chat)
- aider-chat.dist (python312Packages.aider-chat.dist)
- private-gpt
- private-gpt.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist
- python312Packages.shazamio
- python312Packages.shazamio.dist
- python313Packages.gradio
- python313Packages.gradio.dist
- python313Packages.shazamio
- python313Packages.shazamio.dist
- shaq
- shaq.dist
- vimPlugins.aider-nvim

  :white_check_mark: 50 packages built:

- ffsubsync
- ffsubsync.dist
- git-sim
- git-sim.dist
- gruut (python312Packages.gruut)
- gruut.dist (python312Packages.gruut.dist)
- lacus
- lacus.dist
- manim (python312Packages.manim)
- manim-slides
- manim-slides.dist
- manim.dist (python312Packages.manim.dist)
- python312Packages.aigpy
- python312Packages.aigpy.dist
- python312Packages.auditok
- python312Packages.auditok.dist
- python312Packages.gradio
- python312Packages.gradio-client
- python312Packages.gradio-client.dist
- python312Packages.gradio-pdf
- python312Packages.gradio-pdf.dist
- python312Packages.gradio.dist
- python312Packages.lacuscore
- python312Packages.lacuscore.dist
- python312Packages.manim-slides
- python312Packages.manim-slides.dist
- python312Packages.markitdown
- python312Packages.markitdown.dist
- python312Packages.pydub
- python312Packages.pydub.dist
- python313Packages.aigpy
- python313Packages.aigpy.dist
- python313Packages.auditok
- python313Packages.auditok.dist
- python313Packages.gradio-client
- python313Packages.gradio-client.dist
- python313Packages.gradio-pdf
- python313Packages.gradio-pdf.dist
- python313Packages.gruut
- python313Packages.gruut.dist
- python313Packages.manim
- python313Packages.manim-slides
- python313Packages.manim-slides.dist
- python313Packages.manim.dist
- python313Packages.pydub
- python313Packages.pydub.dist
- tidal-dl
- tidal-dl.dist
- tts
- tts.dist

---
### `x86_64-darwin`

  :x: 21 packages failed to build:

- aider-chat (python312Packages.aider-chat)
- aider-chat.dist (python312Packages.aider-chat.dist)
- gruut (python312Packages.gruut)
- gruut.dist (python312Packages.gruut.dist)
- private-gpt
- private-gpt.dist
- python312Packages.gradio
- python312Packages.gradio.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist
- python312Packages.shazamio
- python312Packages.shazamio.dist
- python313Packages.gradio
- python313Packages.gradio.dist
- python313Packages.gruut
- python313Packages.gruut.dist
- python313Packages.shazamio
- python313Packages.shazamio.dist
- shaq
- shaq.dist
- vimPlugins.aider-nvim

  :white_check_mark: 32 packages built:

- ffsubsync
- ffsubsync.dist
- lacus
- lacus.dist
- open-webui
- open-webui.dist
- python312Packages.aigpy
- python312Packages.aigpy.dist
- python312Packages.auditok
- python312Packages.auditok.dist
- python312Packages.gradio-client
- python312Packages.gradio-client.dist
- python312Packages.gradio-pdf
- python312Packages.gradio-pdf.dist
- python312Packages.lacuscore
- python312Packages.lacuscore.dist
- python312Packages.markitdown
- python312Packages.markitdown.dist
- python312Packages.pydub
- python312Packages.pydub.dist
- python313Packages.aigpy
- python313Packages.aigpy.dist
- python313Packages.auditok
- python313Packages.auditok.dist
- python313Packages.gradio-client
- python313Packages.gradio-client.dist
- python313Packages.gradio-pdf
- python313Packages.gradio-pdf.dist
- python313Packages.pydub
- python313Packages.pydub.dist
- tidal-dl
- tidal-dl.dist

---
### `aarch64-darwin`

  :x: 23 packages failed to build:

- aider-chat (python312Packages.aider-chat)
- aider-chat.dist (python312Packages.aider-chat.dist)
- gruut (python312Packages.gruut)
- gruut.dist (python312Packages.gruut.dist)
- private-gpt
- private-gpt.dist
- python312Packages.gradio
- python312Packages.gradio.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist
- python312Packages.shazamio
- python312Packages.shazamio.dist
- python313Packages.gradio
- python313Packages.gradio.dist
- python313Packages.gruut
- python313Packages.gruut.dist
- python313Packages.shazamio
- python313Packages.shazamio.dist
- shaq
- shaq.dist
- tts
- tts.dist
- vimPlugins.aider-nvim

  :white_check_mark: 32 packages built:

- ffsubsync
- ffsubsync.dist
- lacus
- lacus.dist
- open-webui
- open-webui.dist
- python312Packages.aigpy
- python312Packages.aigpy.dist
- python312Packages.auditok
- python312Packages.auditok.dist
- python312Packages.gradio-client
- python312Packages.gradio-client.dist
- python312Packages.gradio-pdf
- python312Packages.gradio-pdf.dist
- python312Packages.lacuscore
- python312Packages.lacuscore.dist
- python312Packages.markitdown
- python312Packages.markitdown.dist
- python312Packages.pydub
- python312Packages.pydub.dist
- python313Packages.aigpy
- python313Packages.aigpy.dist
- python313Packages.auditok
- python313Packages.auditok.dist
- python313Packages.gradio-client
- python313Packages.gradio-client.dist
- python313Packages.gradio-pdf
- python313Packages.gradio-pdf.dist
- python313Packages.pydub
- python313Packages.pydub.dist
- tidal-dl
- tidal-dl.dist
