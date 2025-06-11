From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {mkcal,lib2geom}: use ctestCheckHook, openmvs: remove redundant check phase
Date: Wed, 11 Jun 2025 06:29:59 +0000
Message-ID: <415713.r2915817597@nixpkgs.nixlore.dev>
In-Reply-To: <415713@nixpkgs.nixlore.dev>
References: <415713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415713#pullrequestreview-2915817597
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Happy to see that such a hook got added!

Changes LGTM.

(My OCD is *utterly unsatisfied* with how/where you chose to add `ctestCheckHook` and the new attributes to the files, but I'd rather not block on personal preferences like that and just fix it in the files I maintain whenever I have to touch them again :sweat_smile:)

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 415713`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- spring
- springLobby

  :white_check_mark: 130 packages built:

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
- cosmic-settings-daemon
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
- kakounePlugins.rep
- lib2geom
- lib2geom.dev
- lomiri.lomiri-calendar-app
- luksmeta
- lyra-cursors
- mate.mate-panel-with-applets
- mate.mate-utils
- material-cursors
- mkcal
- mkcal.dev
- mkcal.doc
- mojave-gtk-theme
- numix-cursor-theme
- numix-solarized-gtk-theme
- openmvs
- pdftowrite
- pdftowrite.dist
- plata-theme
- pop-gtk-theme
- python312Packages.diagrams
- python312Packages.diagrams.dist
- python312Packages.osc-diagram
- python312Packages.osc-diagram.dist
- python313Packages.diagrams
- python313Packages.diagrams.dist
- python313Packages.osc-diagram
- python313Packages.osc-diagram.dist
- qtorganizer-mkcal
- tang
- tang.man
- vimix-cursors
- volantes-cursors
- wpa_supplicant_gui

Reviewed-by: OPNA2608 <OPNA2608@users.noreply.github.com>
