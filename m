From: "karstx" <karstx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] desktopToDarwinBundle: fix 16x, 32x app icons
Date: Sat, 23 Nov 2024 23:26:11 +0000
Message-ID: <358247.c2495688118@nixpkgs.nixlore.dev>
In-Reply-To: <358247@nixpkgs.nixlore.dev>
References: <358247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358247#issuecomment-2495688118
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 358247`

---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- desktopToDarwinBundle
- python311Packages.icnsutil
- python311Packages.icnsutil.dist
- python312Packages.icnsutil
- python312Packages.icnsutil.dist

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- desktopToDarwinBundle
- python311Packages.icnsutil
- python311Packages.icnsutil.dist
- python312Packages.icnsutil
- python312Packages.icnsutil.dist

---
### `x86_64-darwin`

  :fast_forward: 21 packages marked as broken and skipped:

- ghidra
- ghidra-extensions.findcrypt
- ghidra-extensions.ghidra-delinker-extension
- ghidra-extensions.ghidra-golanganalyzerextension
- ghidra-extensions.gnudisassembler
- ghidra-extensions.lightkeeper
- ghidra-extensions.machinelearning
- ghidra-extensions.ret-sync
- ghidra-extensions.sleighdevtools
- gimpPlugins.exposureBlend
- gimpPlugins.resynthesizer
- khoj
- khoj.dist
- private-gpt
- private-gpt.dist
- python311Packages.private-gpt
- python311Packages.private-gpt.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist
- rtfm
- tijolo

  :x: 12 packages failed to build:

- dune3d
- emojione
- gimpPlugins.bimp
- gimpPlugins.gap
- librum
- opcua-client-gui
- opcua-client-gui.dist
- python311Packages.pdf2docx
- python311Packages.pdf2docx.dist
- saga
- sioyek
- volantes-cursors

  :white_check_mark: 106 packages built:

- apkleaks
- apkleaks.dist
- asciidoc-full
- asciidoc-full-with-plugins
- asciidoc-full-with-plugins.dist
- asciidoc-full.dist
- azpainter
- beamerpresenter
- browsr
- browsr.dist
- cadzinho
- dblatexFull
- ddd
- desktopToDarwinBundle
- diagrams-as-code
- diagrams-as-code.dist
- dsview
- element-desktop
- element-desktop-wayland
- fastqc
- gcs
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
- gtkwave
- hackneyed
- hikounomizu
- inkscape
- inkscape-extensions.textext
- inkscape-extensions.textext.dist
- inkscape-with-extensions
- jadx
- k40-whisperer
- kakounePlugins.rep
- llpp
- logisim
- logisim-evolution
- lyra-cursors
- manga-cli
- mars-mips
- mcomix
- mcomix.dist
- meld
- mupdf
- mupdf.bin
- mupdf.dev
- mupdf.doc
- mupdf.man
- numix-cursor-theme
- pulseview
- python311Packages.diagrams
- python311Packages.diagrams.dist
- python311Packages.icnsutil
- python311Packages.icnsutil.dist
- python311Packages.llama-index
- python311Packages.llama-index-readers-file
- python311Packages.llama-index-readers-file.dist
- python311Packages.llama-index-readers-s3
- python311Packages.llama-index-readers-s3.dist
- python311Packages.llama-index.dist
- python311Packages.osc-diagram
- python311Packages.osc-diagram.dist
- python311Packages.pymupdf
- python311Packages.pymupdf.dist
- python311Packages.pytikz-allefeld
- python311Packages.pytikz-allefeld.dist
- python312Packages.diagrams
- python312Packages.diagrams.dist
- python312Packages.icnsutil
- python312Packages.icnsutil.dist
- python312Packages.llama-index
- python312Packages.llama-index-readers-file
- python312Packages.llama-index-readers-file.dist
- python312Packages.llama-index-readers-s3
- python312Packages.llama-index-readers-s3.dist
- python312Packages.llama-index.dist
- python312Packages.osc-diagram
- python312Packages.osc-diagram.dist
- python312Packages.pdf2docx
- python312Packages.pdf2docx.dist
- python312Packages.pymupdf
- python312Packages.pymupdf.dist
- python312Packages.pytikz-allefeld
- python312Packages.pytikz-allefeld.dist
- qalculate-gtk
- remmina
- smuview
- spatialite_gui
- supersonic
- termpdfpy
- termpdfpy.dist
- texpresso
- thonny
- thonny.dist
- viking
- vimPlugins.openscad-nvim
- virt-manager
- virt-manager.dist
- zathura

---
### `aarch64-darwin`

  :fast_forward: 25 packages marked as broken and skipped:

- gimpPlugins.exposureBlend
- gimpPlugins.resynthesizer
- khoj
- khoj.dist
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
- tijolo
- volantes-cursors

  :x: 7 packages failed to build:

- emojione
- gimpPlugins.bimp
- gimpPlugins.gap
- python311Packages.pdf2docx
- python311Packages.pdf2docx.dist
- saga
- sioyek

  :white_check_mark: 106 packages built:

- apkleaks
- apkleaks.dist
- asciidoc-full
- asciidoc-full-with-plugins
- asciidoc-full-with-plugins.dist
- asciidoc-full.dist
- azpainter
- beamerpresenter
- browsr
- browsr.dist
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
- ghidra-extensions.findcrypt
- ghidra-extensions.ghidra-delinker-extension
- ghidra-extensions.ghidra-golanganalyzerextension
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
- gtkwave
- hackneyed
- hikounomizu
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
- lyra-cursors
- manga-cli
- mars-mips
- mcomix
- mcomix.dist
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
- python311Packages.pymupdf
- python311Packages.pymupdf.dist
- python311Packages.pytikz-allefeld
- python311Packages.pytikz-allefeld.dist
- python312Packages.diagrams
- python312Packages.diagrams.dist
- python312Packages.icnsutil
- python312Packages.icnsutil.dist
- python312Packages.osc-diagram
- python312Packages.osc-diagram.dist
- python312Packages.pdf2docx
- python312Packages.pdf2docx.dist
- python312Packages.pymupdf
- python312Packages.pymupdf.dist
- python312Packages.pytikz-allefeld
- python312Packages.pytikz-allefeld.dist
- qalculate-gtk
- remmina
- smuview
- spatialite_gui
- supersonic
- termpdfpy
- termpdfpy.dist
- texpresso
- thonny
- thonny.dist
- viking
- vimPlugins.openscad-nvim
- virt-manager
- virt-manager.dist
- zathura
