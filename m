From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shaderc: 2022.4 -> 2023.8
Date: Mon, 23 Oct 2023 19:41:59 +0000
Message-ID: <262415.c1775904635@nixpkgs.nixlore.dev>
In-Reply-To: <262415@nixpkgs.nixlore.dev>
References: <262415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262415#issuecomment-1775904635
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 262415` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  15 packages marked as broken and skipped:

- adl
- feishin
- obs-studio-plugins.obs-hyperion
- python310Packages.dm-sonnet
- python310Packages.dm-sonnet.dist
- python310Packages.tensorflow-datasets
- python310Packages.tensorflow-datasets.dist
- rocmPackages.llvm.flang
- rocmPackages.llvm.flang.doc
- rocmPackages.llvm.flang.info
- rocmPackages.llvm.flang.man
- rocmPackages_5.llvm.flang
- rocmPackages_5.llvm.flang.doc
- rocmPackages_5.llvm.flang.info
- rocmPackages_5.llvm.flang.man

  3 packages failed to build:

- jellyfin-mpv-shim
- jellyfin-mpv-shim.dist
- warzone2100

  228 packages built:

- MIDIVisualizer
- ani-cli
- anime-downloader
- anime-downloader.dist
- anki
- anki.dist
- anki.doc
- anki.man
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
- celluloid
- corrscope
- corrscope.dist
- cplay-ng
- cplay-ng.dist
- curseradio
- curseradio.dist
- deepin.dde-gsettings-schemas
- deepin.deepin-movie-reborn
- deepin.deepin-movie-reborn.dev
- deepin.deepin-music
- deepin.deepin-voice-note
- dmlive
- dra-cla
- eaglemode
- emulationstation
- ff2mpv
- ffcast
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
- gonic
- handbrake
- haruna
- hydrus
- hydrus.doc
- hypnotix
- imagination
- jellyfin
- jellyfin-ffmpeg
- jellyfin-ffmpeg.bin
- jellyfin-ffmpeg.data
- jellyfin-ffmpeg.dev
- jellyfin-ffmpeg.doc
- jellyfin-ffmpeg.lib
- jellyfin-ffmpeg.man
- jellyfin-media-player
- jftui
- kaffeine
- klipperscreen
- kphotoalbum
- libplacebo
- libsForQt5.elisa (plasma5Packages.elisa)
- libsForQt5.elisa.dev (plasma5Packages.elisa.dev)
- libsForQt5.kdenlive (plasma5Packages.kdenlive)
- libsForQt5.phonon-backend-vlc (plasma5Packages.phonon-backend-vlc)
- libsForQt5.plasmatube (plasma5Packages.plasmatube)
- soundkonverter (libsForQt5.soundkonverter)
- libsForQt5.tokodon (plasma5Packages.tokodon)
- libvlc
- linux-wallpaperengine
- liquidsoap
- manim
- manim.dist
- megaglest
- memento
- minitube
- mnemosyne
- mnemosyne.dist
- mpc-qt
- mpv
- mpv-unwrapped
- mpv-unwrapped.dev
- mpv-unwrapped.man
- mpvScripts.inhibit-gnome
- mpvScripts.mpris
- mpvScripts.thumbfast
- mpvpaper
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
- peek
- photoqt
- plex-media-player
- plex-mpv-shim
- plex-mpv-shim.dist
- printrun
- printrun.dist
- pympress
- pympress.dist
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
- python310Packages.mpv
- python310Packages.mpv.dist
- python310Packages.pydub
- python310Packages.pydub.dist
- python310Packages.pyglet
- python310Packages.pyglet.dist
- python310Packages.pyrender
- python310Packages.pyrender.dist
- python310Packages.python-vlc
- python310Packages.python-vlc.dist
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
- python311Packages.shazamio
- python311Packages.shazamio.dist
- qimgv
- radioboat
- reaper
- restream
- rocmPackages.llvm.mlir (rocmPackages_5.llvm.mlir)
- rofi-screenshot
- shaderc
- shaderc.bin
- shaderc.dev
- shaderc.lib
- shaderc.static
- shaq
- shaq.dist
- somafm-cli
- strawberry
- stremio
- sublime-music
- sublime-music.dist
- subtitleedit
- sunshine
- superTuxKart
- supersonic
- supersonic-wayland
- tidal-dl
- tidal-dl.dist
- tomato-c
- tone
- video-trimmer
- vlc
- vokoscreen
- wtwitch
- youtube-tui
- ytfzf
- ytui-music

Logs for the failed packages:
warzone2100-4.3.5
<pre>FAILED: src/CMakeFiles/warzone2100.dir/urlrequest.cpp.o
/nix/store/zlzz2z48s7ry0hkl55xiqp5a73b4mzrg-gcc-wrapper-12.3.0/bin/g++ -DCURL_OPENSSL_DOES_NOT_REQUIRE_LOCKS_INIT -DENABLE_DISCORD -DHAVE_CONFIG_H -DJSON_USE_IMPLICIT_CONVERSIONS=0 -DNLOHMANN_JSON_NAMESPACE=nl>
/build/warzone2100/src/urlrequest.cpp: In function 'void urlSelectSSLBackend()':
/build/warzone2100/src/urlrequest.cpp:1273:145: error: 'CURLSSLBACKEND_NSS' is deprecated: since 8.3.0.  [-Werror=deprecated-declarations]
 1273 |         const std::vector<curl_sslbackend> backendPreferencesOrder = {CURLSSLBACKEND_SCHANNEL, CURLSSLBACKEND_DARWINSSL, CURLSSLBACKEND_GNUTLS, CURLSSLBACKEND_NSS};
      |                                                                                                                                                 ^~~~~~~~~~~~~~~~~~
In file included from /build/warzone2100/src/urlrequest.h:23,
                 from /build/warzone2100/src/urlrequest.cpp:50:
/nix/store/p3rqdfcpr5mh6qcdsnv8q7p05ghfxaxy-curl-8.4.0-dev/include/curl/curl.h:162:3: note: declared here
  162 |   CURLSSLBACKEND_NSS                    CURL_DEPRECATED(8.3.0, "") = 3,
      |   ^~~~~~~~~~~~~~~~~~
cc1plus: all warnings being treated as errors
</pre>
pywebview-4.3.3 (dependency of failed jellyfin)
<pre>Executing setuptoolsBuildPhase
Traceback (most recent call last):
  File "/build/source/nix_run_setup", line 8, in <module>
    exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/ffll6glz3gwx342z0ch8wx30p5cnqz1z-python3-3.11.5/lib/python3.11/tokenize.py", line 396, in open
    buffer = _builtin_open(filename, 'rb')
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
FileNotFoundError: [Errno 2] No such file or directory: 'setup.py'
/nix/store/bbxdw4rgwwl3gnajri82yidr1nlsfskf-stdenv-linux/setup: line 1596: pop_var_context: head of shell_variables not a function context
