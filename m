From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] exiftool: add missing dependencies
Date: Fri, 17 Jan 2025 17:21:13 +0000
Message-ID: <368911.c2598839057@nixpkgs.nixlore.dev>
In-Reply-To: <368911@nixpkgs.nixlore.dev>
References: <368911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368911#issuecomment-2598839057
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 368911`

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- digikam
- gcstar
- paperless-ngx
- tinygo
- xyce
- xyce-parallel
- xyce-parallel.doc
- xyce.doc

  :white_check_mark: 78 packages built:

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
- exiftool (perl540Packages.ImageExifTool)
- exiftool.devdoc (perl540Packages.ImageExifTool.devdoc)
- fastcap
- fastcap.doc
- fgallery
- geeqie
- gotenberg
- hugin
- img2pdf (python312Packages.img2pdf)
- img2pdf.dist (python312Packages.img2pdf.dist)
- immich
- klipper-firmware
- klipper-flash
- manga-cli
- mat2 (python312Packages.mat2)
- mat2.dist (python312Packages.mat2.dist)
- megapixels
- metadata-cleaner
- ne
- nhentai
- nhentai.dist
- nuweb
- ocrmypdf (python312Packages.ocrmypdf)
- ocrmypdf.dist (python312Packages.ocrmypdf.dist)
- opentx
- pdfarranger
- pdfarranger.dist
- perl538Packages.IOCompressBrotli
- perl538Packages.IOCompressBrotli.devdoc
- perl538Packages.ImageExifTool
- perl538Packages.ImageExifTool.devdoc
- perl540Packages.IOCompressBrotli
- perl540Packages.IOCompressBrotli.devdoc
- phockup
- photofield
- photoprism
- pict-rs
- python312Packages.pyexiftool
- python312Packages.pyexiftool.dist
- recoll (python312Packages.recoll)
- python313Packages.img2pdf
- python313Packages.img2pdf.dist
- python313Packages.mat2
- python313Packages.mat2.dist
- python313Packages.ocrmypdf
- python313Packages.ocrmypdf.dist
- python313Packages.pyexiftool
- python313Packages.pyexiftool.dist
- python313Packages.recoll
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
- texliveFull
- texliveFull.info
- texliveFull.man
- texliveMedium
- texliveMedium.info
- texliveMedium.man
- timelapse-deflicker
- yosys-bluespec
- zettlr

---
### `aarch64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- xyce
- xyce-parallel
- xyce-parallel.doc
- xyce.doc

  :x: 31 packages failed to build:

- advi
- ansel
- art
- blahtexml
- blahtexml.doc
- digikam
- gcstar
- gotenberg
- hugin
- immich
- klipper-firmware
- klipper-flash
- ne
- nuweb
- opentx
- paperless-ngx
- python312Packages.pyexiftool
- python312Packages.pyexiftool.dist
- recoll (python312Packages.recoll)
- python313Packages.ocrmypdf
- python313Packages.ocrmypdf.dist
- python313Packages.recoll
- qmk
- qmk.dist
- rapid-photo-downloader
- ravedude
- recoll-nox
- texliveFull
- texliveFull.info
- texliveFull.man
- tinygo

  :white_check_mark: 47 packages built:

- apostrophe
- avrdude
- avrdudess
- exiftool (perl540Packages.ImageExifTool)
- exiftool.devdoc (perl540Packages.ImageExifTool.devdoc)
- fastcap
- fastcap.doc
- fgallery
- geeqie
- img2pdf (python312Packages.img2pdf)
- img2pdf.dist (python312Packages.img2pdf.dist)
- manga-cli
- mat2 (python312Packages.mat2)
- mat2.dist (python312Packages.mat2.dist)
- megapixels
- metadata-cleaner
- nhentai
- nhentai.dist
- ocrmypdf (python312Packages.ocrmypdf)
- ocrmypdf.dist (python312Packages.ocrmypdf.dist)
- pdfarranger
- pdfarranger.dist
- perl538Packages.IOCompressBrotli
- perl538Packages.IOCompressBrotli.devdoc
- perl538Packages.ImageExifTool
- perl538Packages.ImageExifTool.devdoc
- perl540Packages.IOCompressBrotli
- perl540Packages.IOCompressBrotli.devdoc
- phockup
- photofield
- photoprism
- pict-rs
- python313Packages.img2pdf
- python313Packages.img2pdf.dist
- python313Packages.mat2
- python313Packages.mat2.dist
- python313Packages.pyexiftool
- python313Packages.pyexiftool.dist
- rapid-photo-downloader.dist
- shutter
- styx
- styx.lib
- styx.themes
- texliveMedium
- texliveMedium.info
- texliveMedium.man
- timelapse-deflicker

---
### `x86_64-darwin`

  :fast_forward: 6 packages marked as broken and skipped:

- gcstar
- pict-rs
- xyce
- xyce-parallel
- xyce-parallel.doc
- xyce.doc

  :x: 9 packages failed to build:

- blahtexml
- blahtexml.doc
- paperless-ngx
- recoll (python312Packages.recoll)
- python313Packages.recoll
- recoll-nox
- texliveFull
- texliveFull.info
- texliveFull.man

  :white_check_mark: 42 packages built:

- advi
- exiftool (perl540Packages.ImageExifTool)
- exiftool.devdoc (perl540Packages.ImageExifTool.devdoc)
- img2pdf (python312Packages.img2pdf)
- img2pdf.dist (python312Packages.img2pdf.dist)
- manga-cli
- mat2 (python312Packages.mat2)
- mat2.dist (python312Packages.mat2.dist)
- metadata-cleaner
- ne
- nhentai
- nhentai.dist
- nuweb
- ocrmypdf (python312Packages.ocrmypdf)
- ocrmypdf.dist (python312Packages.ocrmypdf.dist)
- pdfarranger
- pdfarranger.dist
- perl538Packages.IOCompressBrotli
- perl538Packages.IOCompressBrotli.devdoc
- perl538Packages.ImageExifTool
- perl538Packages.ImageExifTool.devdoc
- perl540Packages.IOCompressBrotli
- perl540Packages.IOCompressBrotli.devdoc
- phockup
- photofield
- python312Packages.pyexiftool
- python312Packages.pyexiftool.dist
- python313Packages.img2pdf
- python313Packages.img2pdf.dist
- python313Packages.mat2
- python313Packages.mat2.dist
- python313Packages.ocrmypdf
- python313Packages.ocrmypdf.dist
- python313Packages.pyexiftool
- python313Packages.pyexiftool.dist
- styx
- styx.lib
- styx.themes
- texliveMedium
- texliveMedium.info
- texliveMedium.man
- timelapse-deflicker

---
### `aarch64-darwin`

  :fast_forward: 6 packages marked as broken and skipped:

- gcstar
- pict-rs
- xyce
- xyce-parallel
- xyce-parallel.doc
- xyce.doc

  :x: 3 packages failed to build:

- recoll (python312Packages.recoll)
- python313Packages.recoll
- recoll-nox

  :white_check_mark: 48 packages built:

- advi
- blahtexml
- blahtexml.doc
- exiftool (perl540Packages.ImageExifTool)
- exiftool.devdoc (perl540Packages.ImageExifTool.devdoc)
- img2pdf (python312Packages.img2pdf)
- img2pdf.dist (python312Packages.img2pdf.dist)
- manga-cli
- mat2 (python312Packages.mat2)
- mat2.dist (python312Packages.mat2.dist)
- metadata-cleaner
- ne
- nhentai
- nhentai.dist
- nuweb
- ocrmypdf (python312Packages.ocrmypdf)
- ocrmypdf.dist (python312Packages.ocrmypdf.dist)
- paperless-ngx
- pdfarranger
- pdfarranger.dist
- perl538Packages.IOCompressBrotli
- perl538Packages.IOCompressBrotli.devdoc
- perl538Packages.ImageExifTool
- perl538Packages.ImageExifTool.devdoc
- perl540Packages.IOCompressBrotli
- perl540Packages.IOCompressBrotli.devdoc
- phockup
- photofield
- python312Packages.pyexiftool
- python312Packages.pyexiftool.dist
- python313Packages.img2pdf
- python313Packages.img2pdf.dist
- python313Packages.mat2
- python313Packages.mat2.dist
- python313Packages.ocrmypdf
- python313Packages.ocrmypdf.dist
- python313Packages.pyexiftool
- python313Packages.pyexiftool.dist
- styx
- styx.lib
- styx.themes
- texliveFull
- texliveFull.info
- texliveFull.man
- texliveMedium
- texliveMedium.info
- texliveMedium.man
- timelapse-deflicker
