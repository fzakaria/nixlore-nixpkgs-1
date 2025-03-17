From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311: fix _ctypes build on darwin
Date: Mon, 17 Mar 2025 19:35:43 +0000
Message-ID: <390454.c2730624662@nixpkgs.nixlore.dev>
In-Reply-To: <390454@nixpkgs.nixlore.dev>
References: <390454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390454#issuecomment-2730624662
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 390454`

---
### `aarch64-darwin`

  :fast_forward: 25 packages marked as broken and skipped:

- asciidoc-full
- asciidoc-full-with-plugins
- asciidoc-full-with-plugins.dist
- asciidoc-full.dist
- auto-multiple-choice
- blender
- buck
- dupeguru
- frescobaldi
- frescobaldi.dist
- fx-cast-bridge
- kakounePlugins.rep
- libtorrent-rasterbar-1_2_x
- libtorrent-rasterbar-1_2_x.dev
- libtorrent-rasterbar-1_2_x.python
- lilypond
- lilypond-unstable
- lilypond-unstable-with-fonts
- lilypond-with-fonts
- mx-puppet-discord
- python312Packages.jianpu-ly
- python312Packages.jianpu-ly.dist
- python313Packages.jianpu-ly
- python313Packages.jianpu-ly.dist
- rep

  :x: 72 packages failed to build:

- banana-vera
- cassandra (cassandra_4)
- cassandra_3_0
- cassandra_3_11
- couchdb3
- db-rest
- dooit
- dooit-extras
- dooit-extras.dist
- dooit.dist
- elmPackages.elm-coverage
- elmPackages.elm-format
- elmPackages.elm-instrument
- elmPackages.elm-verify-examples
- elmPackages.elmi-to-json
- ggshield
- ggshield.dist
- gpodder
- haskell.compiler.ghc810 (haskell.compiler.ghc8107)
- haskell.compiler.ghc810.doc (haskell.compiler.ghc8107.doc)
- haskell.compiler.ghc90 (haskell.compiler.ghc902)
- haskell.compiler.ghc90.doc (haskell.compiler.ghc902.doc)
- haskell.compiler.ghc92 (haskell.compiler.ghc928)
- haskell.compiler.ghc92.doc (haskell.compiler.ghc928.doc)
- haskell.compiler.ghc925
- haskell.compiler.ghc925.doc
- haskell.compiler.ghc926
- haskell.compiler.ghc926.doc
- haskell.compiler.ghc927
- haskell.compiler.ghc927.doc
- haskell.compiler.ghc94 (haskell.compiler.ghc948)
- haskell.compiler.ghc94.doc (haskell.compiler.ghc948.doc)
- haskell.compiler.ghc947
- haskell.compiler.ghc947.doc
- haskell.compiler.integer-simple.ghc810 (haskell.compiler.integer-simple.ghc8107)
- haskell.compiler.integer-simple.ghc810.doc (haskell.compiler.integer-simple.ghc8107.doc)
- haskell.compiler.native-bignum.ghc90 (haskell.compiler.native-bignum.ghc902)
- haskell.compiler.native-bignum.ghc90.doc (haskell.compiler.native-bignum.ghc902.doc)
- haskell.compiler.native-bignum.ghc92 (haskell.compiler.native-bignum.ghc928)
- haskell.compiler.native-bignum.ghc92.doc (haskell.compiler.native-bignum.ghc928.doc)
- haskell.compiler.native-bignum.ghc925
- haskell.compiler.native-bignum.ghc925.doc
- haskell.compiler.native-bignum.ghc926
- haskell.compiler.native-bignum.ghc926.doc
- haskell.compiler.native-bignum.ghc927
- haskell.compiler.native-bignum.ghc927.doc
- haskell.compiler.native-bignum.ghc94 (haskell.compiler.native-bignum.ghc948)
- haskell.compiler.native-bignum.ghc94.doc (haskell.compiler.native-bignum.ghc948.doc)
- haskell.compiler.native-bignum.ghc947
- haskell.compiler.native-bignum.ghc947.doc
- haskell.packages.ghc92.haskell-language-server
- haskell.packages.ghc94.haskell-language-server
- jtdx
- kolla
- kolla.dist
- ldmud-full
- nodejs-slim_18
- nodejs-slim_18.libv8
- openshot-qt
- openshot-qt.dist
- sdrangel
- smassh
- smassh.dist
- spidermonkey_91
- spidermonkey_91.dev
- steamback
- steamback.dist
- toolong
- toolong.dist
- trunk-recorder
- welle-io
- xlog

  :white_check_mark: 98 packages built:

- akkoma-admin-fe
- base16-builder
- bashate
- bashate.dist
- blackmagic
- bulk_extractor
- circus
- circus.dist
- clever-tools
- corepack_18
- cubicsdr
- dblatex
- dblatexFull
- deepsecrets
- deepsecrets.dist
- direwolf
- dump1090
- fldigi
- freedv
- gcc-arm-embedded (gcc-arm-embedded-12)
- gcc-arm-embedded-13
- gfal2-util
- gfal2-util.dist
- git-doc (git-doc.doc, gitFull.doc)
- gitFull
- gitSVN
- gitSVN.doc
- gnuradio
- gnuradioMinimal
- gnuradioPackages.lora_sdr
- gnuradioPackages.lora_sdr.dev
- gnuradioPackages.osmosdr
- gnuradioPackages.osmosdr.dev
- gqrx (gqrx-portaudio)
- gqrx-gr-audio
- hamlib (hamlib_3)
- hamlib_4
- j2cli
- j2cli.dist
- katawa-shoujo-re-engineered
- kluctl
- lemmy-ui
- libsForQt5.libopenshot (plasma5Packages.libopenshot)
- macs2
- macs2.dist
- manuskript
- matrix-appservice-slack
- mbutil
- mbutil.dist
- mealie
- mealie.dist
- meshcentral
- nitrokey-fido2-firmware
- nitrokey-pro-firmware
- nitrokey-start-firmware
- nodejs_18
- nodejs_18.libv8
- openvscode-server
- perl538Packages.SVNSimple
- perl538Packages.SVNSimple.devdoc
- perl540Packages.SVNSimple
- perl540Packages.SVNSimple.devdoc
- pixel2svg
- pixel2svg.dist
- proxmark3
- py3c
- pysolfc
- pysolfc.dist
- python310
- python310Full
- python311
- python311Full
- python312Packages.soapysdr-with-plugins
- python313Packages.soapysdr-with-plugins
- python39
- python39Full
- qlog
- qmk
- qmk.dist
- renpy
- rtl_433
- sapling
- sapling.dist
- sdrpp
- sigdigger
- soapyaudio
- soapysdr-with-plugins
- subversionClient
- subversionClient.dev
- subversionClient.man
- suscan
- svn2git
- thefuck
- thefuck.dist
- thelounge
- volk_2
- vscode-extensions.reditorsupport.r
- yadm
