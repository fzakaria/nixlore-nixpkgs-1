From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] exiftool: add missing dependencies
Date: Sat, 15 Nov 2025 15:36:28 +0000
Message-ID: <368911.r3468156200@nixpkgs.nixlore.dev>
In-Reply-To: <368911@nixpkgs.nixlore.dev>
References: <368911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368911#pullrequestreview-3468156200
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

this looks good to me, the failures don't appear related

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 368911`
Commit: `ab0038400600281cd996d7fdbdfd3a9765124855`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- plakativ
- plakativ.dist
- xyce
- xyce-parallel
- xyce-parallel.doc
- xyce.doc

  :white_check_mark: 94 packages built:

- advi
- ansel
- apostrophe
- art
- avrdude
- avrdudess
- blahtexml
- blahtexml.doc
- bluespec
- bluespec.doc
- digikam
- exiftool (perl540Packages.ImageExifTool, perlPackages.ImageExifTool)
- exiftool.devdoc (perl540Packages.ImageExifTool.devdoc, perlPackages.ImageExifTool.devdoc)
- f2
- fastcap
- fastcap.doc
- fgallery
- fzf-preview
- gcstar
- geeqie
- go-away
- gotenberg
- gotenberg.hyphen
- hugin
- img2pdf (python313Packages.img2pdf)
- img2pdf.dist (python313Packages.img2pdf.dist)
- immich
- klipper-firmware
- klipper-flash
- manga-cli
- mat2 (python313Packages.mat2)
- mat2.dist (python313Packages.mat2.dist)
- megapixels
- metadata-cleaner
- ne
- nuweb
- ocrmypdf (python313Packages.ocrmypdf)
- ocrmypdf.dist (python313Packages.ocrmypdf.dist)
- opentx
- paperless-ngx
- paperless-ngx.dist
- pdfarranger
- pdfarranger.dist
- perl538Packages.IOCompressBrotli
- perl538Packages.IOCompressBrotli.devdoc
- perl538Packages.ImageExifTool
- perl538Packages.ImageExifTool.devdoc
- perlPackages.IOCompressBrotli (perl540Packages.IOCompressBrotli)
- perlPackages.IOCompressBrotli.devdoc (perl540Packages.IOCompressBrotli.devdoc)
- phockup
- photofield
- photoprism
- pict-rs
- python312Packages.img2pdf
- python312Packages.img2pdf.dist
- python312Packages.mat2
- python312Packages.mat2.dist
- python312Packages.ocrmypdf
- python312Packages.ocrmypdf.dist
- python312Packages.pyexiftool
- python312Packages.pyexiftool.dist
- python312Packages.recoll
- python313Packages.pyexiftool
- python313Packages.pyexiftool.dist
- recoll (python313Packages.recoll)
- qmk
- qmk.dist
- rapid-photo-downloader
- rapid-photo-downloader.dist
- ravedude
- recoll-nox
- shutter
- styx
- styx.lib
- styx.themes
- superfile
- tests.texlive.allLanguages.etex
- tests.texlive.allLanguages.latex
- tests.texlive.allLanguages.luatex
- tests.texlive.binaries
- tests.texlive.dvipng.basic
- tests.texlive.dvisvgm
- tests.texlive.hyphen-base
- tests.texlive.shebangs
- texliveFull
- texliveFull.info
- texliveFull.man
- texliveMedium
- texliveMedium.info
- texliveMedium.man
- timelapse-deflicker
- tinygo
- yosys-bluespec
- zettlr

---

Error logs: `x86_64-linux`

xyce
<pre>checking for uname... yes
checking for amd_valid in -lamd... yes
checking for main in -lteuchoscore... yes
configure: WARNING: Unable to find export file: Makefile.export.Teuchos.  Using predefined library dependencies.
checking for main in -lteuchoscore... (cached) yes
checking for main in -lteuchosremainder... yes
checking for main in -lteuchosnumerics... yes
checking for main in -lteuchoscomm... yes
checking for main in -lteuchosparameterlist... yes
checking for trilinos_klu_defaults in -ltrilinosss... yes
configure: WARNING: Unable to find export file: Makefile.export.Triutils.  Using predefined library dependencies.
checking for main in -ltriutils... yes
configure: WARNING: Unable to find export file: Makefile.export.Epetra.  Using predefined library dependencies.
checking for main in -lepetra... yes
configure: WARNING: Unable to find export file: Makefile.export.EpetraExt.  Using predefined library dependencies.
checking for main in -lepetraext... yes
checking for g++ -std=gnu++11 options needed to detect all undeclared functions... none needed
checking whether HAVE_TEUCHOS_COMPLEX is declared... yes
checking for Teuchos_SerialDenseMatrix.hpp... no
configure: error: Unable to compile a test program against Trilinos that includes Teuchos_Serial_DenseMatrix.hpp.  It is possible Trilinos was not properly configured or the environment has changed since Trilinos was installed.  See config.log for more information.</pre>

xyce-parallel
<pre>checking for library containing MPI_Bcast... none required
checking for amd_valid in -lamd... yes
checking for main in -lteuchoscore... yes
configure: WARNING: Unable to find export file: Makefile.export.Teuchos.  Using predefined library dependencies.
checking for main in -lteuchoscore... (cached) yes
checking for main in -lteuchosremainder... yes
checking for main in -lteuchosnumerics... yes
checking for main in -lteuchoscomm... yes
checking for main in -lteuchosparameterlist... yes
checking for trilinos_klu_defaults in -ltrilinosss... yes
configure: WARNING: Unable to find export file: Makefile.export.Triutils.  Using predefined library dependencies.
checking for main in -ltriutils... yes
configure: WARNING: Unable to find export file: Makefile.export.Epetra.  Using predefined library dependencies.
checking for main in -lepetra... yes
configure: WARNING: Unable to find export file: Makefile.export.EpetraExt.  Using predefined library dependencies.
checking for main in -lepetraext... yes
checking for mpicxx -std=gnu++11 options needed to detect all undeclared functions... none needed
checking whether HAVE_TEUCHOS_COMPLEX is declared... yes
checking for Teuchos_SerialDenseMatrix.hpp... no
configure: error: Unable to compile a test program against Trilinos that includes Teuchos_Serial_DenseMatrix.hpp.  It is possible Trilinos was not properly configured or the environment has changed since Trilinos was installed.  See config.log for more information.</pre>

Reviewed-by: keysmashes <keysmashes@users.noreply.github.com>
