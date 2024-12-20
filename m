From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib2geom: fix cross compilation
Date: Fri, 20 Dec 2024 16:05:58 +0000
Message-ID: <366690.r2517859958@nixpkgs.nixlore.dev>
In-Reply-To: <366690@nixpkgs.nixlore.dev>
References: <366690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366690#pullrequestreview-2517859958
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 366690`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- spring
- springLobby

  :white_check_mark: 121 packages built:

- adapta-gtk-theme
- arc-theme
- arx-libertatis
- asciidoc-full
- asciidoc-full-with-plugins
- asciidoc-full-with-plugins.dist
- asciidoc-full.dist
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
- dblatexFull
- diagrams-as-code
- diagrams-as-code.dist
- disorderfs
- emojione
- fim
- find-billy
- hackneyed
- hikounomizu
- inkscape
- inkscape-extensions.textext
- inkscape-extensions.textext.dist
- inkscape-with-extensions
- iso-flags
- iso-flags-png-320x240
- k40-whisperer
- rep (kakounePlugins.rep)
- lib2geom
- lib2geom.dev
- luksmeta
- lyra-cursors
- mate.mate-panel-with-applets
- mate.mate-utils
- material-cursors
- mojave-gtk-theme
- numix-cursor-theme
- numix-solarized-gtk-theme
- plata-theme
- pop-gtk-theme
- python311Packages.diagrams
- python311Packages.diagrams.dist
- python311Packages.osc-diagram
- python311Packages.osc-diagram.dist
- python312Packages.diagrams
- python312Packages.diagrams.dist
- python312Packages.osc-diagram
- python312Packages.osc-diagram.dist
- tang
- tang.man
- vimix-cursors
- volantes-cursors
- wpa_supplicant_gui

`pkgsCross.aarch64-multiplatform.lib2geom` builds with this change and doesn't without:
```
error: builder for '/nix/store/k8w958xqn4542svr9lbj93j62slknfkd-lib2geom-aarch64-unknown-linux-gnu-1.4.drv' failed with exit code 1;
       last 25 log lines:
       > Package 'expat', required by 'fontconfig', not found
       > Package expat was not found in the pkg-config search path.
       > Perhaps you should add the directory containing `expat.pc'
       > to the PKG_CONFIG_PATH environment variable
       > Package 'expat', required by 'fontconfig', not found
       > Package expat was not found in the pkg-config search path.
       > Perhaps you should add the directory containing `expat.pc'
       > to the PKG_CONFIG_PATH environment variable
       > Package 'expat', required by 'fontconfig', not found
       > Package expat was not found in the pkg-config search path.
       > Perhaps you should add the directory containing `expat.pc'
       > to the PKG_CONFIG_PATH environment variable
       > Package 'expat', required by 'fontconfig', not found
       > -- Checking for module 'gsl'
       > --   Found gsl, version 2.8
       > CMake Error at /nix/store/4k2h9qsps52n1v56zq03yi67dwmxa81i-cmake-3.30.5/share/cmake-3.30/Modules/FindPackageHandleStandardArgs.cmake:233 (message):
       >   Could NOT find GTest (missing: GTEST_LIBRARY GTEST_INCLUDE_DIR
       >   GTEST_MAIN_LIBRARY)
       > Call Stack (most recent call first):
       >   /nix/store/4k2h9qsps52n1v56zq03yi67dwmxa81i-cmake-3.30.5/share/cmake-3.30/Modules/FindPackageHandleStandardArgs.cmake:603 (_FPHSA_FAILURE_MESSAGE)
       >   /nix/store/4k2h9qsps52n1v56zq03yi67dwmxa81i-cmake-3.30.5/share/cmake-3.30/Modules/FindGTest.cmake:273 (FIND_PACKAGE_HANDLE_STANDARD_ARGS)
       >   tests/CMakeLists.txt:2 (find_package)
       >
       >
       > -- Configuring incomplete, errors occurred!
       For full logs, run 'nix log /nix/store/k8w958xqn4542svr9lbj93j62slknfkd-lib2geom-aarch64-unknown-linux-gnu-1.4.drv'.
```

Reviewed-by: misuzu <misuzu@users.noreply.github.com>
