From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace substituteAll with replaceVars (#1)
Date: Sun, 15 Dec 2024 21:23:30 +0000
Message-ID: <365440.c2544073774@nixpkgs.nixlore.dev>
In-Reply-To: <365440@nixpkgs.nixlore.dev>
References: <365440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365440#issuecomment-2544073774
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- postgresql13JitPackages.pgvecto-rs
- postgresql13Packages.pgvecto-rs
- postgresql17JitPackages.pgvecto-rs
- postgresql17Packages.pgvecto-rs

  :x: 5 packages failed to build:

- obs-studio-plugins.obs-transition-table
- python311Packages.heudiconv
- python311Packages.heudiconv.dist
- python312Packages.heudiconv
- python312Packages.heudiconv.dist

  :white_check_mark: 189 packages built:

- activitywatch
- ansible-cmdb
- ansible-cmdb.dist
- apptainer
- apptainer-overriden-nixos
- authenticator
- auto-cpufreq
- auto-cpufreq.dist
- aw-server-rust
- bashblog
- bcache-tools
- bonnmotion
- bottles
- bottles-unwrapped
- budgie-control-center
- budgie-control-center.debug
- budgie-session
- budgie-session.debug
- budgie-session.man
- calyx-vpn
- cargo-benchcmp
- chawan
- cheese
- cheese.devdoc
- cheese.man
- cjdns
- cosmocc
- cosmopolitan
- cosmopolitan.dist
- coz
- curseradio
- curseradio.dist
- cytoscape
- davfs2
- dcm2niix
- deja-dup
- dmensamenu
- dmensamenu.dist
- ebpf-verifier
- edgedb
- emacsPackages.lsp-bridge
- evolution-ews
- evolutionWithPlugins
- febio
- febio-studio
- flottbot
- fprintd
- fprintd-tod
- fprintd-tod.devdoc
- fprintd.devdoc
- fractal
- fxlinuxprintutil
- gammu
- glycin-loaders
- gnome-decoder
- gnome-music
- govulncheck
- grilo-plugins
- heroic
- home-assistant-component-tests.sms
- hplipWithPlugin
- hypnotix
- ibus-engines.hangul
- inochi-creator
- kazam
- kazam.dist
- keybase
- leocad
- libelfin
- libpam-wrapper
- librum
- libsForQt5.kdenlive
- libvpl
- likwid
- loupe
- luaformatter
- mangohud
- mangohud.doc
- mangohud.man
- mangojuice
- mysql-workbench
- nekoray
- networkmanager-fortisslvpn
- networkmanager-iodine
- networkmanager-l2tp
- networkmanager-openconnect
- networkmanager-openvpn
- networkmanager-vpnc
- nifskope
- nitter
- novnc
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
- onionshare
- onionshare-gui
- onionshare-gui.dist
- onionshare.dist
- org-stats
- passage
- pika-backup
- postgresql14JitPackages.pgvecto-rs
- postgresql14Packages.pgvecto-rs
- postgresql15JitPackages.pgvecto-rs
- postgresql15Packages.pgvecto-rs
- postgresql16JitPackages.pgvecto-rs
- postgresql16Packages.pgvecto-rs
- protontricks
- protontricks.dist
- python-cosmopolitan
- python311Packages.caffe
- python311Packages.caffe.bin
- python311Packages.pypamtest
- python311Packages.python-gammu
- python311Packages.python-gammu.dist
- python312Packages.pypamtest
- python312Packages.python-gammu
- python312Packages.python-gammu.dist
- qgis
- qgis-ltr
- qvge
- r128gain
- r128gain.dist
- riseup-vpn
- rtfm
- scanservjs
- shotcut
- sing-geosite
- siyuan
- snapshot
- static-server
- stumpish
- teavpn2
- tmuxPlugins.fingers
- tmuxPlugins.tmux-thumbs
- totem
- typescript-language-server
- vdhcoapp
- veracrypt
- vym
- vym.man
- warsow
- warsow-engine
- webcord-vencord
- weechatScripts.multiline
- weechatScripts.wee-slack
- wingpanel-indicator-ayatana
- xborders
- xborders.dist
- yabridge
- you-get
- you-get.dist
- zsh-powerlevel10k

---

The failing packages are failing on master, too.
