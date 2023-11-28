From: "rhododendrox" <rhododendrox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libplacebo: 5.264.1 -> 6.338.1
Date: Tue, 28 Nov 2023 12:47:27 +0000
Message-ID: <269415.c1829775016@nixpkgs.nixlore.dev>
In-Reply-To: <269415@nixpkgs.nixlore.dev>
References: <269415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269415#issuecomment-1829775016
X-GitHub-Login: rhododendrox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 269415` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages marked as broken and skipped:

- feishin
- obs-studio-plugins.obs-hyperion
- python310Packages.dm-sonnet
- python310Packages.dm-sonnet.dist
- python310Packages.tensorflow-datasets
- python310Packages.tensorflow-datasets.dist
- python311Packages.dm-sonnet
- python311Packages.dm-sonnet.dist
- python311Packages.tensorflow-datasets
- python311Packages.tensorflow-datasets.dist

  117 packages failed to build:

- MIDIVisualizer
- arcanPackages.all-wrapped
- arcanPackages.arcan
- arcanPackages.arcan-wrapped
- arcanPackages.cat9-wrapped
- arcanPackages.durden-wrapped
- ffmpeg-full (arcanPackages.ffmpeg ,ffmpeg_6-full)
- ffmpeg-full.bin (arcanPackages.ffmpeg.bin ,ffmpeg_6-full.bin)
- ffmpeg-full.data (arcanPackages.ffmpeg.data ,ffmpeg_6-full.data)
- ffmpeg-full.dev (arcanPackages.ffmpeg.dev ,ffmpeg_6-full.dev)
- ffmpeg-full.doc (arcanPackages.ffmpeg.doc ,ffmpeg_6-full.doc)
- ffmpeg-full.lib (arcanPackages.ffmpeg.lib ,ffmpeg_6-full.lib)
- ffmpeg-full.man (arcanPackages.ffmpeg.man ,ffmpeg_6-full.man)
- arcanPackages.pipeworld-wrapped
- arcanPackages.prio-wrapped
- arcanPackages.xarcan
- audiobookshelf
- corrscope
- corrscope.dist
- escrotum
- escrotum.dist
- escrotum.man
- ffcast
- haruna
- imagination
- libsForQt5.kdenlive (plasma5Packages.kdenlive)
- soundkonverter (libsForQt5.soundkonverter)
- liquidsoap
- manim
- manim.dist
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
- python311Packages.aigpy
- python311Packages.aigpy.dist
- python311Packages.auditok
- python311Packages.auditok.dist
- python311Packages.gradio
- python311Packages.gradio-client
- python311Packages.gradio-client.dist
- python311Packages.gradio.dist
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
- restream
- rofi-screenshot
- shaq
- shaq.dist
- tidal-dl
- tidal-dl.dist
- tone
- video-trimmer
- vokoscreen

  78 packages built:

- adl
- ani-cli
- anime-downloader
- anime-downloader.dist
- anki
- anki.dist
- anki.doc
- anki.man
- celluloid
- cplay-ng
- cplay-ng.dist
- curseradio
- curseradio.dist
- deepin.dde-gsettings-schemas
- deepin.deepin-movie-reborn
- deepin.deepin-movie-reborn.dev
- dmlive
- dra-cla
- ff2mpv
- gonic
- hydrus
- hydrus.doc
- hypnotix
- jellyfin
- jellyfin-ffmpeg
- jellyfin-ffmpeg.bin
- jellyfin-ffmpeg.data
- jellyfin-ffmpeg.dev
- jellyfin-ffmpeg.doc
- jellyfin-ffmpeg.lib
- jellyfin-ffmpeg.man
- jellyfin-media-player
- jellyfin-mpv-shim
- jellyfin-mpv-shim.dist
- jftui
- klipperscreen
- libplacebo (libplacebo_6)
- libplacebo_5
- libsForQt5.plasmatube (plasma5Packages.plasmatube)
- libsForQt5.tokodon (plasma5Packages.tokodon)
- linux-wallpaperengine
- memento
- minitube
- mnemosyne
- mnemosyne.dist
- mov-cli
- mov-cli.dist
- mpc-qt
- mpv
- mpv-unwrapped
- mpv-unwrapped.dev
- mpv-unwrapped.man
- mpvScripts.inhibit-gnome
- mpvScripts.mpris
- mpvScripts.thumbfast
- mpvpaper
- photoqt
- plex-media-player
- plex-mpv-shim
- plex-mpv-shim.dist
- python310Packages.mpv
- python310Packages.mpv.dist
- python311Packages.mpv
- python311Packages.mpv.dist
- qimgv
- radioboat
- somafm-cli
- stremio
- sublime-music
- sublime-music.dist
- subtitleedit
- supersonic
- supersonic-wayland
- tomato-c
- wtwitch
- youtube-tui
- ytfzf
- ytui-music

All failed builds should be a consequence of ffmpeg_6-full failing to build.
When [the pr updating ffmpeg to 6.1](https://github.com/NixOS/nixpkgs/pull/270429) gets merged into master, I'll rebase my branch onto it.
After that everything should be fixed.
