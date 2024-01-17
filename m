From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frei0r: 1.8.0 -> 2.3.1
Date: Wed, 17 Jan 2024 19:23:56 +0000
Message-ID: <277934.r1828024142@nixpkgs.nixlore.dev>
In-Reply-To: <277934@nixpkgs.nixlore.dev>
References: <277934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277934#pullrequestreview-1828024142
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

all failures are also listed as failing on master
https://malob.github.io/nix-review-tools-reports/nixpkgs:trunk/nixpkgs_trunk_1803662.html

Result of `nixpkgs-review pr 277934` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  26 packages marked as broken and skipped:

- handbrake
- liquidsoap
- manim
- manim.dist
- olive-editor
- python311Packages.moderngl-window
- python311Packages.moderngl-window.dist
- python311Packages.pyglet
- python311Packages.pyglet.dist
- python311Packages.pyrender
- python311Packages.pyrender.dist
- python311Packages.pytmx
- python311Packages.pytmx.dist
- python311Packages.shazamio
- python311Packages.shazamio.dist
- python312Packages.aigpy
- python312Packages.aigpy.dist
- python312Packages.moderngl-window
- python312Packages.moderngl-window.dist
- python312Packages.pyglet
- python312Packages.pyglet.dist
- python312Packages.pytmx
- python312Packages.pytmx.dist
- rofi-screenshot
- shaq
- shaq.dist

  17 packages failed to build:

- corrscope
- corrscope.dist
- ffmpeg_4-full
- ffmpeg_4-full.bin
- ffmpeg_4-full.data
- ffmpeg_4-full.dev
- ffmpeg_4-full.doc
- ffmpeg_4-full.lib
- ffmpeg_4-full.man
- ffsubsync
- ffsubsync.dist
- hikounomizu
- jellyfin
- python312Packages.auditok
- python312Packages.auditok.dist
- python312Packages.pydub
- python312Packages.pydub.dist

  44 packages built:

- MIDIVisualizer
- ffmpeg-full (ffmpeg_6-full)
- ffmpeg-full.bin (ffmpeg_6-full.bin)
- ffmpeg-full.data (ffmpeg_6-full.data)
- ffmpeg-full.dev (ffmpeg_6-full.dev)
- ffmpeg-full.doc (ffmpeg_6-full.doc)
- ffmpeg-full.lib (ffmpeg_6-full.lib)
- ffmpeg-full.man (ffmpeg_6-full.man)
- ffmpeg_5-full
- ffmpeg_5-full.bin
- ffmpeg_5-full.data
- ffmpeg_5-full.dev
- ffmpeg_5-full.doc
- ffmpeg_5-full.lib
- ffmpeg_5-full.man
- frei0r
- libsForQt5.mlt (plasma5Packages.mlt)
- libsForQt5.mlt.dev (plasma5Packages.mlt.dev)
- mlt
- mlt.dev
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
- python311Packages.mlt
- python311Packages.mlt.dev
- python311Packages.pydub
- python311Packages.pydub.dist
- python311Packages.speechbrain
- python311Packages.speechbrain.dist
- python311Packages.torchaudio
- python311Packages.torchaudio.dist
- python312Packages.mlt
- python312Packages.mlt.dev
- qt6Packages.mlt (yuzuPackages.mlt)
- qt6Packages.mlt.dev (yuzuPackages.mlt.dev)
- tidal-dl
- tidal-dl.dist

---

Result of `nixpkgs-review pr 277934` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages marked as broken and skipped:

- python311Packages.dm-sonnet
- python311Packages.dm-sonnet.dist
- python311Packages.shazamio
- python311Packages.shazamio.dist
- python311Packages.tensorflow-datasets
- python311Packages.tensorflow-datasets.dist
- python312Packages.aigpy
- python312Packages.aigpy.dist
- shaq
- shaq.dist

  26 packages failed to build:

- corrscope
- corrscope.dist
- ffmpeg_4-full
- ffmpeg_4-full.bin
- ffmpeg_4-full.data
- ffmpeg_4-full.dev
- ffmpeg_4-full.doc
- ffmpeg_4-full.lib
- ffmpeg_4-full.man
- ffsubsync
- ffsubsync.dist
- manim
- manim.dist
- obs-studio-plugins.obs-backgroundremoval
- python311Packages.fairseq
- python311Packages.fairseq.dist
- python311Packages.moderngl-window
- python311Packages.moderngl-window.dist
- python312Packages.auditok
- python312Packages.auditok.dist
- python312Packages.moderngl-window
- python312Packages.moderngl-window.dist
- python312Packages.pydub
- python312Packages.pydub.dist
- python312Packages.pytmx
- python312Packages.pytmx.dist

  118 packages built:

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
- ffmpeg_5-full
- ffmpeg_5-full.bin
- ffmpeg_5-full.data
- ffmpeg_5-full.dev
- ffmpeg_5-full.doc
- ffmpeg_5-full.lib
- ffmpeg_5-full.man
- flowblade
- frei0r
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
- krita
- libsForQt5.kdenlive (plasma5Packages.kdenlive)
- libsForQt5.mlt (plasma5Packages.mlt)
- libsForQt5.mlt.dev (plasma5Packages.mlt.dev)
- soundkonverter (libsForQt5.soundkonverter)
- liquidsoap
- mlt
- mlt.dev
- obs-studio
- obs-studio-plugins.advanced-scene-switcher
- obs-studio-plugins.droidcam-obs
- obs-studio-plugins.input-overlay
- obs-studio-plugins.looking-glass-obs
- obs-studio-plugins.obs-3d-effect
- obs-studio-plugins.obs-command-source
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
- obs-studio-plugins.obs-transition-table
- obs-studio-plugins.obs-tuna
- obs-studio-plugins.obs-vaapi
- obs-studio-plugins.obs-vertical-canvas
- obs-studio-plugins.obs-vintage-filter
- obs-studio-plugins.obs-vkcapture
- obs-studio-plugins.obs-websocket
- obs-studio-plugins.waveform
- obs-studio-plugins.wlrobs
- olive-editor
- peek
- printrun
- printrun.dist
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
- python311Packages.mlt
- python311Packages.mlt.dev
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
- python311Packages.torchaudio
- python311Packages.torchaudio.dist
- python312Packages.mlt
- python312Packages.mlt.dev
- python312Packages.pyglet
- python312Packages.pyglet.dist
- qt6Packages.mlt (yuzuPackages.mlt)
- qt6Packages.mlt.dev (yuzuPackages.mlt.dev)
- restream
- rofi-screenshot
- shotcut
- synfigstudio
- tidal-dl
- tidal-dl.dist
- tone
- vokoscreen

Reviewed-by: ghost <ghost@users.noreply.github.com>
