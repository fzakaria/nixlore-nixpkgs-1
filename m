From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frei0r: 1.8.0 -> 2.3.1
Date: Sun, 31 Dec 2023 22:36:25 +0000
Message-ID: <277934.c1873048352@nixpkgs.nixlore.dev>
In-Reply-To: <277934@nixpkgs.nixlore.dev>
References: <277934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277934#issuecomment-1873048352
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 277934` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages marked as broken and skipped:

- obs-studio-plugins.obs-hyperion
- python310Packages.dm-sonnet
- python310Packages.dm-sonnet.dist
- python310Packages.tensorflow-datasets
- python310Packages.tensorflow-datasets.dist
- python311Packages.dm-sonnet
- python311Packages.dm-sonnet.dist
- python311Packages.tensorflow-datasets
- python311Packages.tensorflow-datasets.dist

  5 packages failed to build:

- obs-studio-plugins.obs-replay-source
- python310Packages.fairseq
- python310Packages.fairseq.dist
- python311Packages.fairseq
- python311Packages.fairseq.dist

  154 packages built:

- MIDIVisualizer
- audiobookshelf
- corrscope
- corrscope.dist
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
- ffsubsync
- ffsubsync.dist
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
- manim
- manim.dist
- mlt
- mlt.dev
- obs-studio
- obs-studio-plugins.advanced-scene-switcher
- obs-studio-plugins.droidcam-obs
- obs-studio-plugins.input-overlay
- obs-studio-plugins.looking-glass-obs
- obs-studio-plugins.obs-3d-effect
- obs-studio-plugins.obs-backgroundremoval
- obs-studio-plugins.obs-command-source
- obs-studio-plugins.obs-freeze-filter
- obs-studio-plugins.obs-gradient-source
- obs-studio-plugins.obs-gstreamer
- obs-studio-plugins.obs-livesplit-one
- obs-studio-plugins.obs-move-transition
- obs-studio-plugins.obs-multi-rtmp
- obs-studio-plugins.obs-mute-filter
- obs-studio-plugins.obs-nvfbc
- obs-studio-plugins.obs-pipewire-audio-capture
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
- python310Packages.aigpy
- python310Packages.aigpy.dist
- python310Packages.auditok
- python310Packages.auditok.dist
- python310Packages.gradio
- python310Packages.gradio-client
- python310Packages.gradio-client.dist
- python310Packages.gradio.dist
- python310Packages.mlt
- python310Packages.mlt.dev
- python310Packages.moderngl-window
- python310Packages.moderngl-window.dist
- python310Packages.pydub
- python310Packages.pydub.dist
- python310Packages.pyglet
- python310Packages.pyglet.dist
- python310Packages.pyrender
- python310Packages.pyrender.dist
- python310Packages.pytmx
- python310Packages.pytmx.dist
- python310Packages.shazamio
- python310Packages.shazamio.dist
- python310Packages.speechbrain
- python310Packages.speechbrain.dist
- python310Packages.torchaudio
- python310Packages.torchaudio.dist
- python311Packages.aigpy
- python311Packages.aigpy.dist
- python311Packages.auditok
- python311Packages.auditok.dist
- python311Packages.gradio
- python311Packages.gradio-client
- python311Packages.gradio-client.dist
- python311Packages.gradio.dist
- python311Packages.mlt
- python311Packages.mlt.dev
- python311Packages.moderngl-window
- python311Packages.moderngl-window.dist
- python311Packages.pydub
- python311Packages.pydub.dist
- python311Packages.pyglet
- python311Packages.pyglet.dist
- python311Packages.pyrender
- python311Packages.pyrender.dist
- python311Packages.pytmx
- python311Packages.pytmx.dist
- python311Packages.shazamio
- python311Packages.shazamio.dist
- python311Packages.speechbrain
- python311Packages.speechbrain.dist
- python311Packages.torchaudio
- python311Packages.torchaudio.dist
- restream
- rofi-screenshot
- shaq
- shaq.dist
- shotcut
- synfigstudio
- tidal-dl
- tidal-dl.dist
- tone
- vokoscreen
