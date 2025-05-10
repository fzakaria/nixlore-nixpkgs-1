From: "grimmauld-bot" <grimmauld-bot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frei0r: remove unused pcre dependency
Date: Sat, 10 May 2025 13:48:46 +0000
Message-ID: <405850.c2868873661@nixpkgs.nixlore.dev>
In-Reply-To: <405850@nixpkgs.nixlore.dev>
References: <405850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405850#issuecomment-2868873661
X-GitHub-Login: grimmauld-bot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 405850`

---
### `aarch64-linux`

  :fast_forward: 14 packages marked as broken and skipped:

- private-gpt
- private-gpt.dist
- python312Packages.markitdown
- python312Packages.markitdown.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist
- python312Packages.shazamio
- python312Packages.shazamio.dist
- python313Packages.markitdown
- python313Packages.markitdown.dist
- python313Packages.shazamio
- python313Packages.shazamio.dist
- shaq
- shaq.dist

  :x: 5 packages failed to build:

- immich
- whisperx (python312Packages.whisperx)
- whisperx.dist (python312Packages.whisperx.dist)
- python313Packages.whisperx
- python313Packages.whisperx.dist

  :white_check_mark: 196 packages built:

- aider-chat (python312Packages.aider-chat)
- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-bedrock
- aider-chat-with-bedrock.dist
- aider-chat-with-browser
- aider-chat-with-browser.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- aider-chat-with-playwright
- aider-chat-with-playwright.dist
- aider-chat.dist (python312Packages.aider-chat.dist)
- audiobookshelf
- escrotum
- escrotum.dist
- escrotum.man
- ffcast
- ffmpeg-full (ffmpeg_7-full)
- ffmpeg-full.bin (ffmpeg_7-full.bin)
- ffmpeg-full.data (ffmpeg_7-full.data)
- ffmpeg-full.dev (ffmpeg_7-full.dev)
- ffmpeg-full.doc (ffmpeg_7-full.doc)
- ffmpeg-full.lib (ffmpeg_7-full.lib)
- ffmpeg-full.man (ffmpeg_7-full.man)
- ffmpeg_4-full
- ffmpeg_4-full.bin
- ffmpeg_4-full.data
- ffmpeg_4-full.dev
- ffmpeg_4-full.doc
- ffmpeg_4-full.lib
- ffmpeg_4-full.man
- ffmpeg_6-full
- ffmpeg_6-full.bin
- ffmpeg_6-full.data
- ffmpeg_6-full.dev
- ffmpeg_6-full.doc
- ffmpeg_6-full.lib
- ffmpeg_6-full.man
- ffsubsync
- ffsubsync.dist
- flowblade
- frei0r
- git-sim
- git-sim.dist
- gruut (python312Packages.gruut)
- gruut.dist (python312Packages.gruut.dist)
- handbrake
- hikounomizu
- imagination
- jellyfin
- jellyfin-ffmpeg
- jellyfin-ffmpeg.bin
- jellyfin-ffmpeg.data
- jellyfin-ffmpeg.dev
- jellyfin-ffmpeg.doc
- jellyfin-ffmpeg.lib
- jellyfin-ffmpeg.man
- kdePackages.kdenlive
- kdePackages.kdenlive.debug
- kdePackages.kdenlive.dev
- kdePackages.kdenlive.devtools
- kdePackages.mlt (qt6Packages.mlt)
- kdePackages.mlt.dev (qt6Packages.mlt.dev)
- krita
- krita-plugin-gmic
- lacus
- lacus.dist
- libsForQt5.kdenlive (plasma5Packages.kdenlive)
- libsForQt5.mlt (plasma5Packages.mlt)
- libsForQt5.mlt.dev (plasma5Packages.mlt.dev)
- soundkonverter (libsForQt5.soundkonverter)
- liquidsoap
- manim (python312Packages.manim)
- manim-slides
- manim-slides.dist
- manim.dist (python312Packages.manim.dist)
- midivisualizer
- mlt
- mlt.dev
- mpvScripts.autosubsync-mpv
- olive-editor
- peek
- printrun
- printrun.dist
- python312Packages.aigpy
- python312Packages.aigpy.dist
- python312Packages.auditok
- python312Packages.auditok.dist
- python312Packages.encodec
- python312Packages.encodec.dist
- python312Packages.gdsfactory
- python312Packages.gdsfactory.dist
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
- python312Packages.manimgl
- python312Packages.manimgl.dist
- python312Packages.mlt
- python312Packages.mlt.dev
- python312Packages.moderngl-window
- python312Packages.moderngl-window.dist
- python312Packages.pyannote-audio
- python312Packages.pyannote-audio.dist
- python312Packages.pydub
- python312Packages.pydub.dist
- python312Packages.pyglet
- python312Packages.pyglet.dist
- python312Packages.pyrender
- python312Packages.pyrender.dist
- python312Packages.pytmx
- python312Packages.pytmx.dist
- python312Packages.smolagents
- python312Packages.smolagents.dist
- python312Packages.speechbrain
- python312Packages.speechbrain.dist
- python312Packages.torch-audiomentations
- python312Packages.torch-audiomentations.dist
- python312Packages.torch-pitch-shift
- python312Packages.torch-pitch-shift.dist
- python312Packages.torchaudio
- python312Packages.torchaudio.dist
- python312Packages.torchcrepe
- python312Packages.torchcrepe.dist
- vllm (python312Packages.vllm)
- vllm.dist (python312Packages.vllm.dist)
- python313Packages.aigpy
- python313Packages.aigpy.dist
- python313Packages.auditok
- python313Packages.auditok.dist
- python313Packages.encodec
- python313Packages.encodec.dist
- python313Packages.gdsfactory
- python313Packages.gdsfactory.dist
- python313Packages.gradio
- python313Packages.gradio-client
- python313Packages.gradio-client.dist
- python313Packages.gradio-pdf
- python313Packages.gradio-pdf.dist
- python313Packages.gradio.dist
- python313Packages.gruut
- python313Packages.gruut.dist
- python313Packages.lacuscore
- python313Packages.lacuscore.dist
- python313Packages.manim
- python313Packages.manim-slides
- python313Packages.manim-slides.dist
- python313Packages.manim.dist
- python313Packages.manimgl
- python313Packages.manimgl.dist
- python313Packages.mlt
- python313Packages.mlt.dev
- python313Packages.moderngl-window
- python313Packages.moderngl-window.dist
- python313Packages.pyannote-audio
- python313Packages.pyannote-audio.dist
- python313Packages.pydub
- python313Packages.pydub.dist
- python313Packages.pyglet
- python313Packages.pyglet.dist
- python313Packages.pyrender
- python313Packages.pyrender.dist
- python313Packages.pytmx
- python313Packages.pytmx.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist
- python313Packages.speechbrain
- python313Packages.speechbrain.dist
- python313Packages.torch-audiomentations
- python313Packages.torch-audiomentations.dist
- python313Packages.torch-pitch-shift
- python313Packages.torch-pitch-shift.dist
- python313Packages.torchaudio
- python313Packages.torchaudio.dist
- python313Packages.torchcrepe
- python313Packages.torchcrepe.dist
- python313Packages.vllm
- python313Packages.vllm.dist
- restream
- rofi-screenshot
- shotcut
- synfigstudio
- tidal-dl
- tidal-dl.dist
- tone
- tts
- tts.dist
- vokoscreen
- wlr-layout-ui
- wlr-layout-ui.dist
