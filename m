From: "JeremiahSecrist" <JeremiahSecrist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] live555: 2024.05.30 -> 2024.06.26
Date: Thu, 08 Aug 2024 08:37:03 +0000
Message-ID: <332628.c2275265430@nixpkgs.nixlore.dev>
In-Reply-To: <332628@nixpkgs.nixlore.dev>
References: <332628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332628#issuecomment-2275265430
X-GitHub-Login: JeremiahSecrist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm going to assume emulation station is not broken because of your change here. :laughing:
Result of `nixpkgs-review pr 332628` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- emulationstation

  88 packages built:

- anilibria-winmaclinux
- arcan
- arcan-all-wrapped
- arcan-wrapped
- arcan.dev
- arcan.lib
- arcan.man
- castero
- castero.dist
- cat9-wrapped
- deepin.deepin-music
- deepin.deepin-voice-note
- durden-wrapped
- eaglemode
- kaffeine
- kdePackages.elisa
- kdePackages.elisa.debug
- kdePackages.elisa.dev
- kdePackages.elisa.devtools
- kdePackages.kasts
- kdePackages.kasts.debug
- kdePackages.kasts.dev
- kdePackages.kasts.devtools
- kdePackages.phonon-vlc
- kdePackages.phonon-vlc.debug
- kdePackages.phonon-vlc.dev
- kdePackages.phonon-vlc.devtools
- kphotoalbum
- libsForQt5.elisa (plasma5Packages.elisa)
- libsForQt5.elisa.dev (plasma5Packages.elisa.dev)
- libsForQt5.phonon-backend-vlc (plasma5Packages.phonon-backend-vlc)
- libvlc
- live555
- megaglest
- minitube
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
- pipeworld-wrapped
- prio-wrapped
- pympress
- pympress.dist
- python311Packages.python-vlc
- python311Packages.python-vlc.dist
- python312Packages.python-vlc
- python312Packages.python-vlc.dist
- reaper
- strawberry (strawberry-qt5)
- strawberry-qt6
- vlc
- vlc-bittorrent
- wtwitch
- xarcan

**Edit:** emulation station is now marked insecure I've tested all the binaries I could that got built. LGTM
