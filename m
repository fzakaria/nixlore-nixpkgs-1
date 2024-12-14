From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libftdi1: fix build with swig 4.3.0
Date: Sat, 14 Dec 2024 10:29:28 +0000
Message-ID: <364816.c2543046071@nixpkgs.nixlore.dev>
In-Reply-To: <364816@nixpkgs.nixlore.dev>
References: <364816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364816#issuecomment-2543046071
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 364816` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  55 packages failed to build:

- collectd
- dvdstyler
- geeqie
- gjay
- glasgow
- glasgow.dist
- indi-full-nonfree
- kodi (kodiPackages.kodi)
- kodi-gbm
- kodi-wayland
- kodiPackages.a4ksubtitles
- kodiPackages.archive_tool
- kodiPackages.iagl
- kodiPackages.inputstream-adaptive
- kodiPackages.inputstream-ffmpegdirect
- kodiPackages.inputstream-rtmp
- kodiPackages.invidious
- kodiPackages.joystick
- kodiPackages.kodi-platform
- kodiPackages.libretro
- kodiPackages.libretro-2048
- kodiPackages.libretro-fuse
- kodiPackages.libretro-genplus
- kodiPackages.libretro-mgba
- kodiPackages.libretro-nestopia
- kodiPackages.libretro-snes9x
- kodiPackages.netflix
- kodiPackages.orftvthek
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
- kodiPackages.youtube
- nextpnr
- nextpnrWithGui
- ola
- python312Packages.brainflow
- python312Packages.brainflow.dist
- python313Packages.brainflow
- python313Packages.brainflow.dist
- qlcplus
- tinygo

  60 packages built:

- arachne-pnr
- audacious
- audacious-plugins
- avrdude
- avrdudess
- blackmagic
- brainflow
- fbida
- fgallery
- flashprog
- flashrom
- fujprog
- fw-ectool
- icestorm
- indi-3rdparty.indi-mgen
- indi-3rdparty.indi-nightscape
- indi-3rdparty.indi-qsi
- jtag-remote-server
- klipper-firmware
- klipper-flash
- libexsid
- libexsid.doc
- libftdi1
- libsidplayfp
- libsidplayfp.doc
- libsigrok
- lirc (python312Packages.lirc)
- openfpgaloader
- openocd
- openocd-rp2040
- opentx
- paprefs
- pulseaudioFull
- pulseaudioFull.dev
- pulseview
- python312Packages.pylibftdi
- python312Packages.pylibftdi.dist
- python312Packages.sigrok
- python313Packages.lirc
- python313Packages.pylibftdi
- python313Packages.pylibftdi.dist
- python313Packages.sigrok
- qmk
- qmk.dist
- qmmp
- qmplay2 (qmplay2-qt6)
- qmplay2-qt5
- raspberrypi-eeprom
- ravedude
- rhythmbox
- rosegarden
- sd-mux-ctrl
- sidplayfp
- sigrok-cli
- smuview
- urjtag
- xine-ui
- xine-ui.dev
- xine-ui.lib
- xine-ui.man
