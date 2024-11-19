From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vvenc: 1.12.0 -> 1.12.1
Date: Tue, 19 Nov 2024 12:54:24 +0000
Message-ID: <357104.c2485640086@nixpkgs.nixlore.dev>
In-Reply-To: <357104@nixpkgs.nixlore.dev>
References: <357104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357104#issuecomment-2485640086
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 357104`

---
### `x86_64-linux`

  :fast_forward: 12 packages marked as broken and skipped:

- python311Packages.dm-sonnet
- python311Packages.dm-sonnet.dist
- python311Packages.shazamio
- python311Packages.shazamio.dist
- python311Packages.tensorflow-datasets
- python311Packages.tensorflow-datasets.dist
- python312Packages.shazamio
- python312Packages.shazamio.dist
- shaq
- shaq.dist
- tts
- tts.dist

  :x: 2 packages failed to build:

- obs-studio-plugins.obs-ndi
- obs-studio-plugins.obs-transition-table

  :white_check_mark: 141 packages built:

- aider-chat
- aider-chat.dist
- audiobookshelf
- escrotum
- escrotum.dist
- escrotum.man
- ffcast
- ffmpeg-full
- ffmpeg-full.bin
- ffmpeg-full.data
- ffmpeg-full.dev
- ffmpeg-full.doc
- ffmpeg-full.lib
- ffmpeg-full.man
- ffsubsync
- ffsubsync.dist
- git-sim
- git-sim.dist
- gruut (python312Packages.gruut)
- gruut.dist (python312Packages.gruut.dist)
- imagination
- kdePackages.kdenlive
- kdePackages.kdenlive.debug
- kdePackages.kdenlive.dev
- kdePackages.kdenlive.devtools
- libsForQt5.kdenlive
- libsForQt5.soundkonverter
- manim (python312Packages.manim)
- manim-slides
- manim-slides.dist
- manim.dist (python312Packages.manim.dist)
- midivisualizer
- obs-studio
- obs-studio-plugins.advanced-scene-switcher
- obs-studio-plugins.droidcam-obs
- obs-studio-plugins.input-overlay
- obs-studio-plugins.looking-glass-obs
- obs-studio-plugins.obs-3d-effect
- obs-studio-plugins.obs-backgroundremoval
- obs-studio-plugins.obs-command-source
- obs-studio-plugins.obs-composite-blur
- obs-studio-plugins.obs-freeze-filter
- obs-studio-plugins.obs-gradient-source
- obs-studio-plugins.obs-gstreamer
- obs-studio-plugins.obs-hyperion
- obs-studio-plugins.obs-livesplit-one
- obs-studio-plugins.obs-move-transition
- obs-studio-plugins.obs-multi-rtmp
- obs-studio-plugins.obs-mute-filter
- obs-studio-plugins.obs-nvfbc
- obs-studio-plugins.obs-pipewire-audio-capture
- obs-studio-plugins.obs-replay-source
- obs-studio-plugins.obs-rgb-levels-filter
- obs-studio-plugins.obs-scale-to-sound
- obs-studio-plugins.obs-shaderfilter
- obs-studio-plugins.obs-source-clone
- obs-studio-plugins.obs-source-record
- obs-studio-plugins.obs-source-switcher
- obs-studio-plugins.obs-teleport
- obs-studio-plugins.obs-text-pthread
- obs-studio-plugins.obs-tuna
- obs-studio-plugins.obs-vaapi
- obs-studio-plugins.obs-vertical-canvas
- obs-studio-plugins.obs-vintage-filter
- obs-studio-plugins.obs-vkcapture
- obs-studio-plugins.obs-webkitgtk
- obs-studio-plugins.obs-websocket
- obs-studio-plugins.waveform
- obs-studio-plugins.wlrobs
- obs-studio.debug
- open-webui
- open-webui.dist
- peek
- printrun
- printrun.dist
- private-gpt
- private-gpt.dist
- python311Packages.aigpy
- python311Packages.aigpy.dist
- python311Packages.auditok
- python311Packages.auditok.dist
- python311Packages.gradio
- python311Packages.gradio-client
- python311Packages.gradio-client.dist
- python311Packages.gradio-pdf
- python311Packages.gradio-pdf.dist
- python311Packages.gradio.dist
- python311Packages.gruut
- python311Packages.gruut.dist
- python311Packages.manim
- python311Packages.manim-slides
- python311Packages.manim-slides.dist
- python311Packages.manim.dist
- python311Packages.moderngl-window
- python311Packages.moderngl-window.dist
- python311Packages.private-gpt
- python311Packages.private-gpt.dist
- python311Packages.pydub
- python311Packages.pydub.dist
- python311Packages.pyglet
- python311Packages.pyglet.dist
- python311Packages.pyrender
- python311Packages.pyrender.dist
- python311Packages.pytmx
- python311Packages.pytmx.dist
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
- python312Packages.manim-slides
- python312Packages.manim-slides.dist
- python312Packages.moderngl-window
- python312Packages.moderngl-window.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist
- python312Packages.pydub
- python312Packages.pydub.dist
- python312Packages.pyglet
- python312Packages.pyglet.dist
- python312Packages.pyrender
- python312Packages.pyrender.dist
- python312Packages.pytmx
- python312Packages.pytmx.dist
- restream
- rofi-screenshot
- tidal-dl
- tidal-dl.dist
- tone
- vimPlugins.aider-nvim
- vokoscreen
- vvenc
- vvenc.dev
- vvenc.lib
- wlr-layout-ui
- wlr-layout-ui.dist

---
### `x86_64-darwin`

  :fast_forward: 14 packages marked as broken and skipped:

- open-webui
- open-webui.dist
- private-gpt
- private-gpt.dist
- python311Packages.private-gpt
- python311Packages.private-gpt.dist
- python311Packages.shazamio
- python311Packages.shazamio.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist
- python312Packages.shazamio
- python312Packages.shazamio.dist
- shaq
- shaq.dist

  :x: 4 packages failed to build:

- python311Packages.gradio
- python311Packages.gradio.dist
- python312Packages.gradio
- python312Packages.gradio.dist

  :white_check_mark: 43 packages built:

- aider-chat
- aider-chat.dist
- ffmpeg-full
- ffmpeg-full.bin
- ffmpeg-full.data
- ffmpeg-full.dev
- ffmpeg-full.doc
- ffmpeg-full.lib
- ffmpeg-full.man
- ffsubsync
- ffsubsync.dist
- gruut (python312Packages.gruut)
- gruut.dist (python312Packages.gruut.dist)
- midivisualizer
- python311Packages.aigpy
- python311Packages.aigpy.dist
- python311Packages.auditok
- python311Packages.auditok.dist
- python311Packages.gradio-client
- python311Packages.gradio-client.dist
- python311Packages.gradio-pdf
- python311Packages.gradio-pdf.dist
- python311Packages.gruut
- python311Packages.gruut.dist
- python311Packages.pydub
- python311Packages.pydub.dist
- python312Packages.aigpy
- python312Packages.aigpy.dist
- python312Packages.auditok
- python312Packages.auditok.dist
- python312Packages.gradio-client
- python312Packages.gradio-client.dist
- python312Packages.gradio-pdf
- python312Packages.gradio-pdf.dist
- python312Packages.pydub
- python312Packages.pydub.dist
- restream
- tidal-dl
- tidal-dl.dist
- vimPlugins.aider-nvim
- vvenc
- vvenc.dev
- vvenc.lib

---
### `aarch64-darwin`

  :fast_forward: 14 packages marked as broken and skipped:

- private-gpt
- private-gpt.dist
- python311Packages.private-gpt
- python311Packages.private-gpt.dist
- python311Packages.shazamio
- python311Packages.shazamio.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist
- python312Packages.shazamio
- python312Packages.shazamio.dist
- shaq
- shaq.dist
- tts
- tts.dist

  :x: 6 packages failed to build:

- open-webui
- open-webui.dist
- python311Packages.gradio
- python311Packages.gradio.dist
- python312Packages.gradio
- python312Packages.gradio.dist

  :white_check_mark: 43 packages built:

- aider-chat
- aider-chat.dist
- ffmpeg-full
- ffmpeg-full.bin
- ffmpeg-full.data
- ffmpeg-full.dev
- ffmpeg-full.doc
- ffmpeg-full.lib
- ffmpeg-full.man
- ffsubsync
- ffsubsync.dist
- gruut (python312Packages.gruut)
- gruut.dist (python312Packages.gruut.dist)
- midivisualizer
- python311Packages.aigpy
- python311Packages.aigpy.dist
- python311Packages.auditok
- python311Packages.auditok.dist
- python311Packages.gradio-client
- python311Packages.gradio-client.dist
- python311Packages.gradio-pdf
- python311Packages.gradio-pdf.dist
- python311Packages.gruut
- python311Packages.gruut.dist
- python311Packages.pydub
- python311Packages.pydub.dist
- python312Packages.aigpy
- python312Packages.aigpy.dist
- python312Packages.auditok
- python312Packages.auditok.dist
- python312Packages.gradio-client
- python312Packages.gradio-client.dist
- python312Packages.gradio-pdf
- python312Packages.gradio-pdf.dist
- python312Packages.pydub
- python312Packages.pydub.dist
- restream
- tidal-dl
- tidal-dl.dist
- vimPlugins.aider-nvim
- vvenc
- vvenc.dev
- vvenc.lib
