From: "askielboe" <askielboe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vvenc: Fix build on Darwin
Date: Wed, 15 Jan 2025 09:24:53 +0000
Message-ID: <373879.c2592101211@nixpkgs.nixlore.dev>
In-Reply-To: <373879@nixpkgs.nixlore.dev>
References: <373879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373879#issuecomment-2592101211
X-GitHub-Login: askielboe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 373879`

---
### `aarch64-darwin`

  :fast_forward: 13 packages marked as broken and skipped:

- handbrake
- private-gpt
- private-gpt.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist
- python312Packages.shazamio
- python312Packages.shazamio.dist
- python313Packages.shazamio
- python313Packages.shazamio.dist
- shaq
- shaq.dist
- tts
- tts.dist

  :x: 18 packages failed to build:

- gruut (python312Packages.gruut)
- gruut.dist (python312Packages.gruut.dist)
- python312Packages.gradio
- python312Packages.gradio.dist
- python313Packages.aigpy
- python313Packages.aigpy.dist
- python313Packages.auditok
- python313Packages.auditok.dist
- python313Packages.gradio
- python313Packages.gradio-client
- python313Packages.gradio-client.dist
- python313Packages.gradio-pdf
- python313Packages.gradio-pdf.dist
- python313Packages.gradio.dist
- python313Packages.gruut
- python313Packages.gruut.dist
- python313Packages.pydub
- python313Packages.pydub.dist

  :white_check_mark: 38 packages built:

- aider-chat (python312Packages.aider-chat)
- aider-chat.dist (python312Packages.aider-chat.dist)
- ffmpeg-full (ffmpeg_7-full)
- ffmpeg-full.bin (ffmpeg_7-full.bin)
- ffmpeg-full.data (ffmpeg_7-full.data)
- ffmpeg-full.dev (ffmpeg_7-full.dev)
- ffmpeg-full.doc (ffmpeg_7-full.doc)
- ffmpeg-full.lib (ffmpeg_7-full.lib)
- ffmpeg-full.man (ffmpeg_7-full.man)
- ffsubsync
- ffsubsync.dist
- lacus
- lacus.dist
- midivisualizer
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
- restream
- tidal-dl
- tidal-dl.dist
- tone
- vimPlugins.aider-nvim
- vvenc
- vvenc.dev
- vvenc.lib
