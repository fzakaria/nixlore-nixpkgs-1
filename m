From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-media-sdk: Search ONEVPLRT in /run/opengl-driver/lib
Date: Wed, 29 May 2024 19:16:55 +0000
Message-ID: <315425.r2086111469@nixpkgs.nixlore.dev>
In-Reply-To: <315425@nixpkgs.nixlore.dev>
References: <315425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315425#pullrequestreview-2086111469
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 315425` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages marked as broken and skipped:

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

  8 packages failed to build:

- python311Packages.fairseq
- python311Packages.fairseq.dist
- python312Packages.fairseq
- python312Packages.fairseq.dist
- python312Packages.manim
- python312Packages.manim-slides
- python312Packages.manim-slides.dist
- python312Packages.manim.dist

  173 packages built:

- MIDIVisualizer
- audiobookshelf
- escrotum
- escrotum.dist
- escrotum.man
- ffcast
- ffmpeg-full (ffmpeg_6-full)
- ffmpeg-full.bin (ffmpeg_6-full.bin)
- ffmpeg-full.data (ffmpeg_6-full.data)
- ffmpeg-full.dev (ffmpeg_6-full.dev)
- ffmpeg-full.doc (ffmpeg_6-full.doc)
- ffmpeg-full.lib (ffmpeg_6-full.lib)
- ffmpeg-full.man (ffmpeg_6-full.man)
- ffmpeg_4-full
- ffmpeg_4-full.bin
- ffmpeg_4-full.data
- ffmpeg_4-full.dev
- ffmpeg_4-full.doc
- ffmpeg_4-full.lib
- ffmpeg_4-full.man
- ffmpeg_5-full
- ffmpeg_5-full.bin
- ffmpeg_5-full.data
- ffmpeg_5-full.dev
- ffmpeg_5-full.doc
- ffmpeg_5-full.lib
- ffmpeg_5-full.man
- ffmpeg_7-full
- ffmpeg_7-full.bin
- ffmpeg_7-full.data
- ffmpeg_7-full.dev
- ffmpeg_7-full.doc
- ffmpeg_7-full.lib
- ffmpeg_7-full.man
- ffsubsync
- ffsubsync.dist
- handbrake
- imagination
- intel-media-sdk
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
- libsForQt5.kdenlive
- libsForQt5.soundkonverter
- liquidsoap
- manim (python311Packages.manim)
- manim-slides
- manim-slides.dist
- manim.dist (python311Packages.manim.dist)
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
- obs-studio-plugins.obs-ndi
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
- obs-studio-plugins.obs-transition-table
- obs-studio-plugins.obs-tuna
- obs-studio-plugins.obs-vaapi
- obs-studio-plugins.obs-vertical-canvas
- obs-studio-plugins.obs-vintage-filter
- obs-studio-plugins.obs-vkcapture
- obs-studio-plugins.obs-webkitgtk
- obs-studio-plugins.obs-websocket
- obs-studio-plugins.waveform
- obs-studio-plugins.wlrobs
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
- python311Packages.manim-slides
- python311Packages.manim-slides.dist
- python311Packages.moderngl-window
- python311Packages.moderngl-window.dist
- python311Packages.private-gpt
- python311Packages.private-gpt.dist
- python311Packages.pyannote-audio
- python311Packages.pyannote-audio.dist
- python311Packages.pydub
- python311Packages.pydub.dist
- python311Packages.pyglet
- python311Packages.pyglet.dist
- python311Packages.pyrender
- python311Packages.pyrender.dist
- python311Packages.pytmx
- python311Packages.pytmx.dist
- python311Packages.speechbrain
- python311Packages.speechbrain.dist
- python311Packages.torch-audiomentations
- python311Packages.torch-audiomentations.dist
- python311Packages.torch-pitch-shift
- python311Packages.torch-pitch-shift.dist
- python311Packages.torchaudio
- python311Packages.torchaudio.dist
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
- python312Packages.moderngl-window
- python312Packages.moderngl-window.dist
- python312Packages.pydub
- python312Packages.pydub.dist
- python312Packages.pyglet
- python312Packages.pyglet.dist
- python312Packages.pyrender
- python312Packages.pyrender.dist
- python312Packages.pytmx
- python312Packages.pytmx.dist
- python312Packages.speechbrain
- python312Packages.speechbrain.dist
- python312Packages.torch-audiomentations
- python312Packages.torch-audiomentations.dist
- python312Packages.torch-pitch-shift
- python312Packages.torch-pitch-shift.dist
- python312Packages.torchaudio
- python312Packages.torchaudio.dist
- restream
- rofi-screenshot
- sunshine
- tidal-dl
- tidal-dl.dist
- tone
- vokoscreen
- wlr-layout-ui
- wlr-layout-ui.dist

(I killed the build for python3Packages.fairseq.)

Reviewed-by: Atemu <Atemu@users.noreply.github.com>
