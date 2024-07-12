From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin.apple_sdk_12_3: init at 12.3
Date: Fri, 12 Jul 2024 19:40:36 +0000
Message-ID: <326406.c2226245156@nixpkgs.nixlore.dev>
In-Reply-To: <326406@nixpkgs.nixlore.dev>
References: <326406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326406#issuecomment-2226245156
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 326406` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  172 packages marked as broken and skipped:

- airshipper
- ajour
- ani-cli
- anilibria-winmaclinux
- anki
- anki.dist
- anki.doc
- anki.man
- arcan
- arcan.dev
- arcan.lib
- arcan.man
- ares
- colloid-kde
- colloid-kde.sddm
- cplay-ng
- cplay-ng.dist
- curseradio
- curseradio.dist
- dmlive
- dra-cla
- dwl
- dwl.man
- eyewitness
- ff2mpv-go
- flet-client-flutter
- flet-client-flutter.debug
- flet-client-flutter.pubcache
- flycast
- fooyin
- gonic
- graphite-kde-theme
- gruvbox-gtk-theme
- gtk-pipe-viewer
- gtk-pipe-viewer.devdoc
- hydrus
- hydrus.doc
- invidtui
- jellyfin-mpv-shim
- jellyfin-mpv-shim.dist
- kaffeine
- ki
- ki.dist
- klipperscreen
- kodiPackages.inputstream-adaptive
- kodiPackages.inputstream-ffmpegdirect
- kodiPackages.inputstream-rtmp
- kodiPackages.joystick
- kodiPackages.libretro
- kodiPackages.libretro-2048
- kodiPackages.libretro-fuse
- kodiPackages.libretro-genplus
- kodiPackages.libretro-mgba
- kodiPackages.libretro-nestopia
- kodiPackages.libretro-snes9x
- kodiPackages.pvr-hdhomerun
- kodiPackages.pvr-hts
- kodiPackages.pvr-iptvsimple
- kodiPackages.pvr-vdr-vnsi
- kodiPackages.steam-controller
- kodiPackages.vfs-libarchive
- kodiPackages.vfs-rar
- kodiPackages.vfs-sftp
- kodiPackages.visualization-fishbmc
- kodiPackages.visualization-goom
- kodiPackages.visualization-matrix
- kodiPackages.visualization-pictureit
- kodiPackages.visualization-projectm
- kodiPackages.visualization-shadertoy
- kodiPackages.visualization-spectrum
- kodiPackages.visualization-starburst
- kodiPackages.visualization-waveform
- kphotoalbum
- labwc
- labwc.man
- latte-dock
- layan-kde
- libsForQt5.bismuth
- libsForQt5.krohnkite
- libsForQt5.kwin-dynamic-workspaces
- libsForQt5.kwin-tiling
- libsForQt5.kzones
- libsForQt5.parachute
- libsForQt5.tokodon
- lightly-boehs
- lightly-qt
- ludusavi
- mate.mate-wayland-session
- mesa-demos
- mnemosyne
- mnemosyne.dist
- mojave-gtk-theme
- mov-cli
- mov-cli.dist
- mpc-qt
- mpv-unwrapped
- mpv-unwrapped.dev
- mpv-unwrapped.doc
- mpv-unwrapped.man
- nightfox-gtk-theme
- nordic
- nordic.sddm
- photoqt
- pipe-viewer
- pipe-viewer.devdoc
- plasma5Packages.bismuth
- plasma5Packages.krohnkite
- plasma5Packages.kwin-dynamic-workspaces
- plasma5Packages.kwin-tiling
- plasma5Packages.kzones
- plasma5Packages.parachute
- plasma5Packages.tokodon
- python311Packages.flet
- python311Packages.flet-runtime
- python311Packages.flet-runtime.dist
- python311Packages.flet.dist
- python311Packages.mpv
- python311Packages.mpv.dist
- python311Packages.py3status
- python311Packages.py3status.dist
- python311Packages.python-vlc
- python311Packages.python-vlc.dist
- python311Packages.qtile-extras
- python311Packages.qtile-extras.dist
- python312Packages.flet
- python312Packages.flet-runtime
- python312Packages.flet-runtime.dist
- python312Packages.flet.dist
- python312Packages.mpv
- python312Packages.mpv.dist
- python312Packages.py3status
- python312Packages.py3status.dist
- python312Packages.python-vlc
- python312Packages.python-vlc.dist
- python312Packages.qtile-extras
- python312Packages.qtile-extras.dist
- qogir-kde
- rivercarro
- scenefx
- shairport-sync
- snapshot
- somafm-cli
- sublime-music
- sublime-music.dist
- subtitleedit
- supersonic
- sway-contrib.grimshot
- sway-contrib.grimshot.man
- tokyonight-gtk-theme
- tomato-c
- utterly-nord-plasma
- vimix-gtk-themes
- vulkan-caps-viewer
- waybox
- wayfire
- wayfirePlugins.firedecor
- wayfirePlugins.focus-request
- wayfirePlugins.wayfire-plugins-extra
- wayfirePlugins.wayfire-shadows
- wayfirePlugins.wcm
- wayfirePlugins.wf-shell
- wayfirePlugins.windecor
- wayfirePlugins.wwp-switcher
- whitesur-gtk-theme
- whitesur-kde
- wio
- wtwitch
- xarcan
- youtube-tui
- ytfzf
- ytui-music
- zed-editor

  1 package failed to build:

- rerun

  22 packages built:

- bite
- darwin.moltenvk
- darwin.moltenvk.bin
- darwin.moltenvk.dev
- dolphin-emu
- fastfetch
- fastfetch.man
- gfxstream
- halloy
- koboldcpp
- libplacebo
- libplacebo_5
- moonlight-qt
- ncnn
- rbdoom-3-bfg
- realesrgan-ncnn-vulkan
- rutabaga_gfx
- vkquake
- vulkan-loader
- vulkan-loader.dev
- vulkan-tools
- wgpu-utils
```bash
Executing cargoCheckHook
++ cargo test -j 10 --profile release --target aarch64-apple-darwin --offline -p rerun --workspace --exclude=crates/rerun/src/lib.rs -- --test-threads=10
warning: `/private/tmp/nix-build-rerun-0.13.0.drv-0/.cargo/config` is deprecated in favor of `config.toml`
note: if you need to support cargo 1.38 or earlier, you can symlink `config` to `config.toml`
warning: `/private/tmp/nix-build-rerun-0.13.0.drv-0/.cargo/config` is deprecated in favor of `config.toml`
note: if you need to support cargo 1.38 or earlier, you can symlink `config` to `config.toml`
error: package ID specification `crates/rerun/src/lib.rs` looks like a file path, maybe try file:///private/tmp/nix-build-rerun-0.13.0.drv-0/source/crates/rerun/src/lib.rs
```
