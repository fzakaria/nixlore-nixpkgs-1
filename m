From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] glm: 0.9.9.8 -> 1.0.1, opensplat: 1.1.2 -> 1.1.3, fix frogatto's engine's build
Date: Mon, 13 May 2024 11:42:59 +0000
Message-ID: <308253.c2107355260@nixpkgs.nixlore.dev>
In-Reply-To: <308253@nixpkgs.nixlore.dev>
References: <308253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308253#issuecomment-2107355260
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Scrumplex Seems like that won't be necessary, the remaining failures I saw were all flaky and went away after a few retires. Or is there any other reason this should be on staging?

---

Result of `nixpkgs-review pr 308253` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- arrayfire
- forge
- linux-wallpaperengine
- python312Packages.torchrl
- python312Packages.torchrl.dist
- shadered

  164 packages built:

- EmptyEpsilon
- advi
- anbox
- apostrophe
- arx-libertatis
- asymptote
- asymptote.doc
- asymptote.info
- asymptote.man
- asymptote.tex
- avrdude
- avrdudess
- blahtexml
- blahtexml.doc
- bluespec
- bluespec.doc
- bottles
- bottles-unwrapped
- calcmysky
- capture
- cemu
- clementine
- curv
- djv
- dune3d
- fastcap
- fastcap.doc
- frogatto
- gamescope
- gamescope-wsi
- giph
- glm
- glm.doc
- gource
- gscreenshot
- gscreenshot.dist
- horizon-eda
- kicad
- kicad-small
- kicad-testing
- kicad-testing-small
- kicad-unstable
- kicad-unstable-small
- kicadAddons.kikit
- kicadAddons.kikit-library
- kikit
- kikit.dist
- klipper-firmware
- klipper-flash
- kodiPackages.visualization-fishbmc
- kodiPackages.visualization-goom
- kodiPackages.visualization-matrix
- kodiPackages.visualization-pictureit
- kodiPackages.visualization-projectm
- kodiPackages.visualization-shadertoy
- kodiPackages.visualization-spectrum
- kodiPackages.visualization-starburst
- kodiPackages.visualization-waveform
- libreoffice (libreoffice-still)
- libreoffice-fresh
- libreoffice-fresh-unwrapped
- libreoffice-qt (libreoffice-qt-still)
- libreoffice-qt-fresh
- libreoffice-qt-fresh-unwrapped
- libreoffice-qt-unwrapped (libreoffice-qt-still-unwrapped)
- libreoffice-unwrapped (libreoffice-still-unwrapped)
- logstalgia
- lomiri.lomiri
- lomiri.lomiri-session
- lomiri.qtmir
- lomiri.qtmir.dev
- maim
- mame
- mame-tools (mame-tools.tools ,mame.tools)
- marble-marcher-ce
- mate.mate-gsettings-overrides
- mate.mate-wayland-session
- mir
- mir.dev
- miriway
- mujoco
- ne
- nuweb
- opencomposite
- opencomposite-helper
- openrw
- openscad-unstable
- opensplat
- opensplatWithCuda
- opentx
- paperwork
- paperwork.dist
- pb_cli
- performous
- projectm
- pymol
- pymol.dist
- python311Packages.dm-control
- python311Packages.dm-control.dist
- python311Packages.horizon-eda
- python311Packages.kicad
- python311Packages.mujoco
- python311Packages.mujoco.dist
- python311Packages.paperwork-backend
- python311Packages.paperwork-backend.dist
- python311Packages.paperwork-shell
- python311Packages.paperwork-shell.dist
- python311Packages.pcbnewtransition
- python311Packages.pcbnewtransition.dist
- python311Packages.shimmy
- python311Packages.shimmy.dist
- python311Packages.torchrl
- python311Packages.torchrl.dist
- python312Packages.horizon-eda
- python312Packages.mujoco
- python312Packages.mujoco.dist
- qmk
- qmk.dist
- recapp
- rofi-screenshot
- screenkey
- screenkey.dist
- shadershark
- slop
- solarus
- solarus-quest-editor
- solarus.dev
- solarus.lib
- stellarium
- superTux
- texliveFull
- texliveFull.info
- texliveFull.man
- texliveMedium
- texliveMedium.info
- texliveMedium.man
- texlivePackages.asymptote
- texlivePackages.asymptote.info
- texlivePackages.asymptote.man
- texlivePackages.asymptote.tex
- texlivePackages.asymptote.texdoc
- tinygo
- unoconv
- vengi-tools
- vite
- vkmark
- wayfire
- wayfirePlugins.firedecor
- wayfirePlugins.focus-request
- wayfirePlugins.wayfire-plugins-extra
- wayfirePlugins.wayfire-shadows
- wayfirePlugins.wcm
- wayfirePlugins.wf-shell
- wayfirePlugins.windecor
- wayfirePlugins.wwp-switcher
- wf-config
- xrgears
- xyce
- xyce-parallel
- xyce-parallel.doc
- xyce.doc
- yaxg
- yosys-bluespec
- zettlr
