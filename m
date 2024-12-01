From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-24.11] desktopToDarwinBundle: fix 16x, 32x app icons
Date: Sun, 01 Dec 2024 19:58:50 +0000
Message-ID: <359844.c2510228679@nixpkgs.nixlore.dev>
In-Reply-To: <359844@nixpkgs.nixlore.dev>
References: <359844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359844#issuecomment-2510228679
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 359844` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  56 packages marked as broken and skipped:

- arcan
- arcan-all-wrapped
- arcan-wrapped
- arcan.dev
- arcan.lib
- arcan.man
- cat9-wrapped
- clevis
- clevis.man
- collision
- ddd
- durden-wrapped
- foomatic-db
- foomatic-db-ppds
- foomatic-db-ppds-withNonfreeDb
- gimp-with-plugins
- gimpPlugins.exposureBlend
- gimpPlugins.resynthesizer
- khoj
- khoj.dist
- luksmeta
- mate.mate-panel-with-applets
- mate.mate-utils
- micropad
- mojave-gtk-theme
- perl538Packages.NetCUPS
- perl538Packages.NetCUPS.devdoc
- perl540Packages.NetCUPS
- perl540Packages.NetCUPS.devdoc
- pipeworld-wrapped
- prio-wrapped
- private-gpt
- private-gpt.dist
- python311Packages.llama-index
- python311Packages.llama-index-readers-file
- python311Packages.llama-index-readers-file.dist
- python311Packages.llama-index-readers-s3
- python311Packages.llama-index-readers-s3.dist
- python311Packages.llama-index.dist
- python311Packages.private-gpt
- python311Packages.private-gpt.dist
- python312Packages.llama-index
- python312Packages.llama-index-readers-file
- python312Packages.llama-index-readers-file.dist
- python312Packages.llama-index-readers-s3
- python312Packages.llama-index-readers-s3.dist
- python312Packages.llama-index.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist
- rtfm
- tang
- tang.man
- tijolo
- toppler
- volantes-cursors
- xarcan

  30 packages failed to build:

- apkleaks
- apkleaks.dist
- browsr
- browsr.dist
- emojione
- ghidra-extensions.lightkeeper
- gimpPlugins.bimp
- gimpPlugins.gap
- hackneyed
- inkscape-extensions.textext
- inkscape-extensions.textext.dist
- jadx
- mcomix
- mcomix.dist
- python311Packages.pdf2docx
- python311Packages.pdf2docx.dist
- python311Packages.pymupdf
- python311Packages.pymupdf.dist
- python311Packages.pytikz-allefeld
- python311Packages.pytikz-allefeld.dist
- python312Packages.pdf2docx
- python312Packages.pdf2docx.dist
- python312Packages.pymupdf
- python312Packages.pymupdf.dist
- python312Packages.pytikz-allefeld
- python312Packages.pytikz-allefeld.dist
- saga
- sioyek
- termpdfpy
- termpdfpy.dist

  82 packages built:

- asciidoc-full
- asciidoc-full-with-plugins
- asciidoc-full-with-plugins.dist
- asciidoc-full.dist
- azpainter
- beamerpresenter (beamerpresenter-mupdf)
- cadzinho
- dblatexFull
- desktopToDarwinBundle
- diagrams-as-code
- diagrams-as-code.dist
- dsview
- dune3d
- element-desktop-wayland
- fastqc
- gcs
- ghidra
- ghidra-extensions.findcrypt
- ghidra-extensions.ghidra-delinker-extension
- ghidra-extensions.ghidra-golanganalyzerextension
- ghidra-extensions.gnudisassembler
- ghidra-extensions.machinelearning
- ghidra-extensions.ret-sync
- ghidra-extensions.sleighdevtools
- gimp (gimpPlugins.gimp)
- gimp.dev (gimpPlugins.gimp.dev)
- gimpPlugins.farbfeld
- gimpPlugins.fourier
- gimpPlugins.gmic
- gimpPlugins.lightning
- gimpPlugins.lqrPlugin
- gimpPlugins.texturize
- gimpPlugins.waveletSharpen
- gpscorrelate
- gtkwave
- hikounomizu
- inkscape
- inkscape-with-extensions
- k40-whisperer
- rep (kakounePlugins.rep)
- librum
- llpp
- logisim
- logisim-evolution
- lyra-cursors
- manga-cli
- mars-mips
- meld
- mupdf
- mupdf.bin
- mupdf.dev
- mupdf.doc
- mupdf.man
- numix-cursor-theme
- opcua-client-gui
- opcua-client-gui.dist
- pulseview
- python311Packages.diagrams
- python311Packages.diagrams.dist
- python311Packages.icnsutil
- python311Packages.icnsutil.dist
- python311Packages.osc-diagram
- python311Packages.osc-diagram.dist
- python312Packages.diagrams
- python312Packages.diagrams.dist
- python312Packages.icnsutil
- python312Packages.icnsutil.dist
- python312Packages.osc-diagram
- python312Packages.osc-diagram.dist
- qalculate-gtk
- remmina
- smuview
- spatialite_gui
- supersonic
- texpresso
- thonny
- thonny.dist
- viking
- vimPlugins.openscad-nvim
- virt-manager
- virt-manager.dist
- zathura
