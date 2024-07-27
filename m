From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.tempora: 5.6.0 -> 5.7.0
Date: Sat, 27 Jul 2024 04:01:09 +0000
Message-ID: <330141.c2253743808@nixpkgs.nixlore.dev>
In-Reply-To: <330141@nixpkgs.nixlore.dev>
References: <330141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330141#issuecomment-2253743808
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 330141` at d2db417d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- spring
- springLobby

  16 packages failed to build:

- ceph <https://gist.github.com/natsukium/fb1304ade2a05cefb57d0f581ffde438> (ceph-dev)
- ceph-client
- ceph-csi
- ceph.dev <https://gist.github.com/natsukium/ba8ee981df21234fb990f193a760da97> (ceph-dev.dev)
- ceph.doc <https://gist.github.com/natsukium/a928f83abe3b856453e35fc44b1986a6> (ceph-dev.doc)
- libceph <https://gist.github.com/natsukium/4acc3d132dd880e846dc0c60868636d7> (ceph.lib ,libceph.dev ,libceph.doc ,libceph.lib ,libceph.man)
- ceph.man <https://gist.github.com/natsukium/65b6cf1522d7b37655a36a6146f0bac7> (ceph-dev.man)
- flexget <https://gist.github.com/natsukium/910d4f37456e2d786e79b43041e9a1d2>
- qemu_full
- qemu_full.debug
- qemu_full.ga
- quickemu
- quickgui
- sambaFull (samba4Full)
- sambaFull.dev (samba4Full.dev)
- sambaFull.man (samba4Full.man)

  122 packages built successfully:

- adapta-gtk-theme
- arc-theme
- arx-libertatis
- asciidoc-full
- asciidoc-full-with-plugins
- ayu-theme-gtk
- breeze-hacked-cursor-theme
- capitaine-cursors
- catppuccin-cursors
- catppuccin-cursors.frappeBlue
- catppuccin-cursors.frappeDark
- catppuccin-cursors.frappeFlamingo
- catppuccin-cursors.frappeGreen
- catppuccin-cursors.frappeLavender
- catppuccin-cursors.frappeLight
- catppuccin-cursors.frappeMaroon
- catppuccin-cursors.frappeMauve
- catppuccin-cursors.frappePeach
- catppuccin-cursors.frappePink
- catppuccin-cursors.frappeRed
- catppuccin-cursors.frappeRosewater
- catppuccin-cursors.frappeSapphire
- catppuccin-cursors.frappeSky
- catppuccin-cursors.frappeTeal
- catppuccin-cursors.frappeYellow
- catppuccin-cursors.latteBlue
- catppuccin-cursors.latteDark
- catppuccin-cursors.latteFlamingo
- catppuccin-cursors.latteGreen
- catppuccin-cursors.latteLavender
- catppuccin-cursors.latteLight
- catppuccin-cursors.latteMaroon
- catppuccin-cursors.latteMauve
- catppuccin-cursors.lattePeach
- catppuccin-cursors.lattePink
- catppuccin-cursors.latteRed
- catppuccin-cursors.latteRosewater
- catppuccin-cursors.latteSapphire
- catppuccin-cursors.latteSky
- catppuccin-cursors.latteTeal
- catppuccin-cursors.latteYellow
- catppuccin-cursors.macchiatoBlue
- catppuccin-cursors.macchiatoDark
- catppuccin-cursors.macchiatoFlamingo
- catppuccin-cursors.macchiatoGreen
- catppuccin-cursors.macchiatoLavender
- catppuccin-cursors.macchiatoLight
- catppuccin-cursors.macchiatoMaroon
- catppuccin-cursors.macchiatoMauve
- catppuccin-cursors.macchiatoPeach
- catppuccin-cursors.macchiatoPink
- catppuccin-cursors.macchiatoRed
- catppuccin-cursors.macchiatoRosewater
- catppuccin-cursors.macchiatoSapphire
- catppuccin-cursors.macchiatoSky
- catppuccin-cursors.macchiatoTeal
- catppuccin-cursors.macchiatoYellow
- catppuccin-cursors.mochaBlue
- catppuccin-cursors.mochaDark
- catppuccin-cursors.mochaFlamingo
- catppuccin-cursors.mochaGreen
- catppuccin-cursors.mochaLavender
- catppuccin-cursors.mochaLight
- catppuccin-cursors.mochaMaroon
- catppuccin-cursors.mochaMauve
- catppuccin-cursors.mochaPeach
- catppuccin-cursors.mochaPink
- catppuccin-cursors.mochaRed
- catppuccin-cursors.mochaRosewater
- catppuccin-cursors.mochaSapphire
- catppuccin-cursors.mochaSky
- catppuccin-cursors.mochaTeal
- catppuccin-cursors.mochaYellow
- cinnamon-screensaver
- clevis
- clevis.man
- coreboot-configurator
- cwltool
- dblatexFull
- disorderfs
- emojione
- errbot
- fava
- fim
- find-billy
- frigate
- hackneyed
- heisenbridge
- hikounomizu
- home-assistant-component-tests.abode
- inkscape
- inkscape-extensions.textext
- inkscape-with-extensions
- iso-flags
- iso-flags-png-320x240
- k40-whisperer
- kabeljau
- rep (kakounePlugins.rep)
- luksmeta
- mate.mate-panel-with-applets
- mate.mate-utils
- material-cursors
- mnemosyne
- mojave-gtk-theme
- numix-cursor-theme
- numix-solarized-gtk-theme
- pip-audit
- plata-theme
- poetry
- poetryPlugins.poetry-audit-plugin
- poetryPlugins.poetry-plugin-up
- pop-gtk-theme
- powerhub
- pyload-ng
- sabnzbd
- sherlock
- snapcraft
- tang
- tang.man
- vimix-cursors
- volantes-cursors
- wpa_supplicant_gui
