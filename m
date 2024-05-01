From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shaderc: 2023.8 -> 2024.0
Date: Wed, 01 May 2024 01:41:04 +0000
Message-ID: <305508.c2087847954@nixpkgs.nixlore.dev>
In-Reply-To: <305508@nixpkgs.nixlore.dev>
References: <305508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305508#issuecomment-2087847954
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 305508` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  24 packages marked as broken and skipped:

- emulationstation
- linux-wallpaperengine
- python311Packages.dm-sonnet
- python311Packages.dm-sonnet.dist
- python311Packages.shazamio
- python311Packages.shazamio.dist
- python311Packages.tensorflow-datasets
- python311Packages.tensorflow-datasets.dist
- python312Packages.shazamio
- python312Packages.shazamio.dist
- rocmPackages.llvm.flang
- rocmPackages.llvm.flang.doc
- rocmPackages.llvm.flang.info
- rocmPackages.llvm.flang.man
- rocmPackages_5.llvm.flang
- rocmPackages_5.llvm.flang.doc
- rocmPackages_5.llvm.flang.info
- rocmPackages_5.llvm.flang.man
- rocmPackages_6.llvm.flang
- rocmPackages_6.llvm.flang.doc
- rocmPackages_6.llvm.flang.info
- rocmPackages_6.llvm.flang.man
- shaq
- shaq.dist

  20 packages failed to build:

- anki
- anki.dist
- anki.doc
- anki.man
- mnemosyne
- mnemosyne.dist
- python311Packages.pyannote-audio
- python311Packages.pyannote-audio.dist
- python311Packages.torch-audiomentations
- python311Packages.torch-audiomentations.dist
- python312Packages.gradio
- python312Packages.gradio-client
- python312Packages.gradio-client.dist
- python312Packages.gradio-pdf
- python312Packages.gradio-pdf.dist
- python312Packages.gradio.dist
- python312Packages.manim-slides
- python312Packages.manim-slides.dist
- python312Packages.pytmx
- python312Packages.pytmx.dist

  306 packages built:

- MIDIVisualizer
- adl
- ani-cli
- anilibria-winmaclinux
- anime-downloader
- anime-downloader.dist
- arcan
- arcan-all-wrapped
- arcan-wrapped
- audiobookshelf
- castero
- castero.dist
- cat9-wrapped
- celluloid
- chiaki4deck
- cplay-ng
- cplay-ng.dist
- curseradio
- curseradio.dist
- deepin.dde-gsettings-schemas
- deepin.deepin-movie-reborn
- deepin.deepin-movie-reborn.dev
- deepin.deepin-music
- deepin.deepin-voice-note
- delfin
- dmlive
- dra-cla
- durden-wrapped
- eaglemode
- escrotum
- escrotum.dist
- escrotum.man
- ff2mpv
- ff2mpv-go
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
- flet-client-flutter
- flet-client-flutter.debug
- flet-client-flutter.pubcache
- gonic
- gpt4all
- gtk-pipe-viewer
- gtk-pipe-viewer.devdoc
- handbrake
- haruna
- hydrus
- hydrus.doc
- hypnotix
- imagination
- invidtui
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
- kaffeine
- kdePackages.elisa
- kdePackages.elisa.debug
- kdePackages.elisa.dev
- kdePackages.elisa.devtools
- kdePackages.kasts
- kdePackages.kasts.debug
- kdePackages.kasts.dev
- kdePackages.kasts.devtools
- kdePackages.kdenlive
- kdePackages.kdenlive.debug
- kdePackages.kdenlive.dev
- kdePackages.kdenlive.devtools
- kdePackages.mpvqt
- kdePackages.mpvqt.debug
- kdePackages.mpvqt.dev
- kdePackages.mpvqt.devtools
- kdePackages.phonon-vlc
- kdePackages.phonon-vlc.debug
- kdePackages.phonon-vlc.dev
- kdePackages.phonon-vlc.devtools
- kdePackages.plasmatube
- kdePackages.plasmatube.debug
- kdePackages.plasmatube.dev
- kdePackages.plasmatube.devtools
- kdePackages.tokodon
- kdePackages.tokodon.debug
- kdePackages.tokodon.dev
- kdePackages.tokodon.devtools
- klipperscreen
- kphotoalbum
- libplacebo
- libplacebo_5
- libsForQt5.elisa (plasma5Packages.elisa)
- libsForQt5.elisa.dev (plasma5Packages.elisa.dev)
- libsForQt5.kdenlive (plasma5Packages.kdenlive)
- libsForQt5.phonon-backend-vlc (plasma5Packages.phonon-backend-vlc)
- libsForQt5.plasmatube (plasma5Packages.plasmatube)
- soundkonverter (libsForQt5.soundkonverter)
- libsForQt5.tokodon (plasma5Packages.tokodon)
- libvlc
- liquidsoap
- manim
- manim-slides
- manim-slides.dist
- manim.dist
- megaglest
- memento
- minitube
- monado
- mov-cli
- mov-cli.dist
- mpc-qt
- mpv
- mpv-unwrapped
- mpv-unwrapped.dev
- mpv-unwrapped.doc
- mpv-unwrapped.man
- mpvScripts.inhibit-gnome
- mpvScripts.mpris
- mpvpaper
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
- opencomposite-helper
- peek
- photoqt
- pipe-viewer
- pipe-viewer.devdoc
- pipeworld-wrapped
- plex-media-player
- plex-mpv-shim
- plex-mpv-shim.dist
- printrun
- printrun.dist
- prio-wrapped
- pympress
- pympress.dist
- python311Packages.aigpy
- python311Packages.aigpy.dist
- python311Packages.auditok
- python311Packages.auditok.dist
- python311Packages.flet
- python311Packages.flet-runtime
- python311Packages.flet-runtime.dist
- python311Packages.flet.dist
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
- python311Packages.mpv
- python311Packages.mpv.dist
- python311Packages.pydub
- python311Packages.pydub.dist
- python311Packages.pyglet
- python311Packages.pyglet.dist
- python311Packages.pyrender
- python311Packages.pyrender.dist
- python311Packages.python-vlc
- python311Packages.python-vlc.dist
- python311Packages.pytmx
- python311Packages.pytmx.dist
- python311Packages.speechbrain
- python311Packages.speechbrain.dist
- python311Packages.torch-pitch-shift
- python311Packages.torch-pitch-shift.dist
- python311Packages.torchaudio
- python311Packages.torchaudio.dist
- python312Packages.aigpy
- python312Packages.aigpy.dist
- python312Packages.auditok
- python312Packages.auditok.dist
- python312Packages.flet
- python312Packages.flet-runtime
- python312Packages.flet-runtime.dist
- python312Packages.flet.dist
- python312Packages.moderngl-window
- python312Packages.moderngl-window.dist
- python312Packages.mpv
- python312Packages.mpv.dist
- python312Packages.pydub
- python312Packages.pydub.dist
- python312Packages.pyglet
- python312Packages.pyglet.dist
- python312Packages.pyrender
- python312Packages.pyrender.dist
- python312Packages.python-vlc
- python312Packages.python-vlc.dist
- python312Packages.speechbrain
- python312Packages.speechbrain.dist
- python312Packages.torch-pitch-shift
- python312Packages.torch-pitch-shift.dist
- python312Packages.torchaudio
- python312Packages.torchaudio.dist
- qimgv
- radioboat
- reaper
- restream
- rocmPackages.llvm.mlir (rocmPackages_6.llvm.mlir)
- rocmPackages_5.llvm.mlir
- rofi-screenshot
- shaderc
- shaderc.bin
- shaderc.dev
- shaderc.lib
- shaderc.static
- somafm-cli
- spotube
- strawberry (strawberry-qt5)
- strawberry-qt6
- stremio
- sublime-music
- sublime-music.dist
- subtitleedit
- superTuxKart
- supersonic
- supersonic-wayland
- svp
- tidal-dl
- tidal-dl.dist
- tomato-c
- tone
- vlc
- vlc-bittorrent
- vokoscreen
- warzone2100
- wlr-layout-ui
- wlr-layout-ui.dist
- wlx-overlay-s
- wtwitch
- xarcan
- youtube-tui
- ytfzf
- ytui-music

only new error is anki and its reverse dependency mnemosyne, but seems unrelated:
```
anki> _______________________________ test_create_open _______________________________
anki> 
anki>     def test_create_open():
...
anki>         # non-writeable dir
anki>         if is_win:
anki>             dir = "c:\root.anki2"
anki>         else:
anki>             dir = "/attachroot.anki2"
anki> >       assertException(Exception, lambda: aopen(dir))
anki> 
anki> pylib/tests/test_collection.py:42: 
anki> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
anki> 
anki> exception = <class 'Exception'>
anki> func = <function test_create_open.<locals>.<lambda> at 0x7ffff29c5c60>
anki> 
anki>     def assertException(exception, func):
anki>         found = False
anki>         try:
anki>             func()
anki>         except exception:
anki>             found = True
anki> >       assert found
anki> E       AssertionError
```
LGTM
