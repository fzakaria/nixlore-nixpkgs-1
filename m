From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] desktopToDarwinBundle: prevent `icnsutil` from introducing incompatible code
Date: Sun, 22 Sep 2024 20:07:06 +0000
Message-ID: <343793.c2366943855@nixpkgs.nixlore.dev>
In-Reply-To: <343793@nixpkgs.nixlore.dev>
References: <343793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343793#issuecomment-2366943855
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 343793` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  32 packages marked as broken and skipped:

- browsr
- browsr.dist
- gimpPlugins.exposureBlend
- gimpPlugins.resynthesizer
- khoj
- khoj.dist
- mcomix
- mcomix.dist
- python311Packages.llama-index
- python311Packages.llama-index-readers-file
- python311Packages.llama-index-readers-file.dist
- python311Packages.llama-index-readers-s3
- python311Packages.llama-index-readers-s3.dist
- python311Packages.llama-index.dist
- python311Packages.pdf2docx
- python311Packages.pdf2docx.dist
- python311Packages.private-gpt
- python311Packages.private-gpt.dist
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
- rtfm
- termpdfpy
- termpdfpy.dist
- volantes-cursors

  8 packages failed to build:

- emojione
- gimpPlugins.bimp
- gimpPlugins.gap
- hackneyed
- hikounomizu
- kabeljau
- podman-desktop
- tijolo

  81 packages built:

- apkleaks
- apkleaks.dist
- asciidoc-full
- asciidoc-full-with-plugins
- asciidoc-full-with-plugins.dist
- asciidoc-full.dist
- beamerpresenter
- cadzinho
- dblatexFull
- desktopToDarwinBundle
- diagrams-as-code
- diagrams-as-code.dist
- dsview
- dune3d
- element-desktop
- element-desktop-wayland
- fastqc
- gcs
- ghidra
- ghidra-extensions.ghidra-delinker-extension
- ghidra-extensions.gnudisassembler
- ghidra-extensions.lightkeeper
- ghidra-extensions.machinelearning
- ghidra-extensions.ret-sync
- ghidra-extensions.sleighdevtools
- gimp
- gimp.dev
- gimpPlugins.farbfeld
- gimpPlugins.fourier
- gimpPlugins.gmic
- gimpPlugins.lightning
- gimpPlugins.lqrPlugin
- gimpPlugins.texturize
- gimpPlugins.waveletSharpen
- gpscorrelate
- inkscape
- inkscape-extensions.textext
- inkscape-extensions.textext.dist
- inkscape-with-extensions
- jadx
- k40-whisperer
- kakounePlugins.rep
- librum
- llpp
- logisim
- logisim-evolution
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
- python311Packages.osc-diagram
- python311Packages.osc-diagram.dist
- python312Packages.diagrams
- python312Packages.diagrams.dist
- python312Packages.osc-diagram
- python312Packages.osc-diagram.dist
- qalculate-gtk
- remmina
- saga
- sioyek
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
