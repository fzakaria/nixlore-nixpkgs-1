From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tesseract: 5.3.4 -> 5.5.0
Date: Mon, 18 Nov 2024 16:00:15 +0000
Message-ID: <353902.c2483462616@nixpkgs.nixlore.dev>
In-Reply-To: <353902@nixpkgs.nixlore.dev>
References: <353902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353902#issuecomment-2483462616
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 353902`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- khoj
- khoj.dist

  :x: 7 packages failed to build:

- almanah
- evolution
- evolution-ews
- evolutionWithPlugins
- k2pdfopt
- spamassassin
- spamassassin.devdoc

  :white_check_mark: 88 packages built:

- arcan
- arcan-all-wrapped
- arcan-wrapped
- arcan.dev
- arcan.lib
- arcan.man
- browsr
- browsr.dist
- cat9-wrapped
- ccextractor
- durden-wrapped
- gImageReader
- gnome-frog
- gscan2pdf
- gscan2pdf.man
- invoice2data
- invoice2data.dist
- kdePackages.skanpage
- kdePackages.skanpage.debug
- kdePackages.skanpage.dev
- kdePackages.skanpage.devtools
- libsForQt5.mauikit-imagetools (plasma5Packages.mauikit-imagetools)
- libsForQt5.pix (plasma5Packages.pix)
- manga-cli
- mcomix
- mcomix.dist
- ocrmypdf (python312Packages.ocrmypdf)
- ocrmypdf.dist (python312Packages.ocrmypdf.dist)
- paperless-ngx
- pdfsandwich
- perl538Packages.ImageOCRTesseract
- perl538Packages.ImageOCRTesseract.devdoc
- perl540Packages.ImageOCRTesseract
- perl540Packages.ImageOCRTesseract.devdoc
- pipeworld-wrapped
- prio-wrapped
- private-gpt
- private-gpt.dist
- python311Packages.layoutparser
- python311Packages.layoutparser.dist
- python311Packages.llama-index
- python311Packages.llama-index-readers-file
- python311Packages.llama-index-readers-file.dist
- python311Packages.llama-index-readers-s3
- python311Packages.llama-index-readers-s3.dist
- python311Packages.llama-index.dist
- python311Packages.ocrmypdf
- python311Packages.ocrmypdf.dist
- python311Packages.pdf2docx
- python311Packages.pdf2docx.dist
- python311Packages.private-gpt
- python311Packages.private-gpt.dist
- python311Packages.pymupdf
- python311Packages.pymupdf.dist
- python311Packages.pytesseract
- python311Packages.pytesseract.dist
- python311Packages.pytikz-allefeld
- python311Packages.pytikz-allefeld.dist
- python311Packages.videocr
- python311Packages.videocr.dist
- python312Packages.layoutparser
- python312Packages.layoutparser.dist
- python312Packages.llama-index
- python312Packages.llama-index-readers-file
- python312Packages.llama-index-readers-file.dist
- python312Packages.llama-index-readers-s3
- python312Packages.llama-index-readers-s3.dist
- python312Packages.llama-index.dist
- python312Packages.pdf2docx
- python312Packages.pdf2docx.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist
- python312Packages.pymupdf
- python312Packages.pymupdf.dist
- python312Packages.pytesseract
- python312Packages.pytesseract.dist
- python312Packages.pytikz-allefeld
- python312Packages.pytikz-allefeld.dist
- python312Packages.videocr
- python312Packages.videocr.dist
- termpdfpy
- termpdfpy.dist
- tesseract (tesseract5)
- textsnatcher
- tika
- vimPlugins.openscad-nvim
- xarcan
- zathura

---
### `aarch64-linux`

  :fast_forward: 12 packages marked as broken and skipped:

- khoj
- khoj.dist
- private-gpt
- private-gpt.dist
- python311Packages.llama-index
- python311Packages.llama-index.dist
- python311Packages.private-gpt
- python311Packages.private-gpt.dist
- python312Packages.llama-index
- python312Packages.llama-index.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist

  :x: 1 package failed to build:

- k2pdfopt

  :white_check_mark: 84 packages built:

- almanah
- arcan
- arcan-all-wrapped
- arcan-wrapped
- arcan.dev
- arcan.lib
- arcan.man
- browsr
- browsr.dist
- cat9-wrapped
- ccextractor
- durden-wrapped
- evolution
- evolution-ews
- evolutionWithPlugins
- gImageReader
- gnome-frog
- gscan2pdf
- gscan2pdf.man
- invoice2data
- invoice2data.dist
- kdePackages.skanpage
- kdePackages.skanpage.debug
- kdePackages.skanpage.dev
- kdePackages.skanpage.devtools
- libsForQt5.mauikit-imagetools (plasma5Packages.mauikit-imagetools)
- libsForQt5.pix (plasma5Packages.pix)
- manga-cli
- mcomix
- mcomix.dist
- ocrmypdf (python312Packages.ocrmypdf)
- ocrmypdf.dist (python312Packages.ocrmypdf.dist)
- paperless-ngx
- pdfsandwich
- perl538Packages.ImageOCRTesseract
- perl538Packages.ImageOCRTesseract.devdoc
- perl540Packages.ImageOCRTesseract
- perl540Packages.ImageOCRTesseract.devdoc
- pipeworld-wrapped
- prio-wrapped
- python311Packages.layoutparser
- python311Packages.layoutparser.dist
- python311Packages.llama-index-readers-file
- python311Packages.llama-index-readers-file.dist
- python311Packages.llama-index-readers-s3
- python311Packages.llama-index-readers-s3.dist
- python311Packages.ocrmypdf
- python311Packages.ocrmypdf.dist
- python311Packages.pdf2docx
- python311Packages.pdf2docx.dist
- python311Packages.pymupdf
- python311Packages.pymupdf.dist
- python311Packages.pytesseract
- python311Packages.pytesseract.dist
- python311Packages.pytikz-allefeld
- python311Packages.pytikz-allefeld.dist
- python311Packages.videocr
- python311Packages.videocr.dist
- python312Packages.layoutparser
- python312Packages.layoutparser.dist
- python312Packages.llama-index-readers-file
- python312Packages.llama-index-readers-file.dist
- python312Packages.llama-index-readers-s3
- python312Packages.llama-index-readers-s3.dist
- python312Packages.pdf2docx
- python312Packages.pdf2docx.dist
- python312Packages.pymupdf
- python312Packages.pymupdf.dist
- python312Packages.pytesseract
- python312Packages.pytesseract.dist
- python312Packages.pytikz-allefeld
- python312Packages.pytikz-allefeld.dist
- python312Packages.videocr
- python312Packages.videocr.dist
- spamassassin
- spamassassin.devdoc
- termpdfpy
- termpdfpy.dist
- tesseract (tesseract5)
- textsnatcher
- tika
- vimPlugins.openscad-nvim
- xarcan
- zathura

---
### `x86_64-darwin`

  :fast_forward: 35 packages marked as broken and skipped:

- almanah
- arcan
- arcan-all-wrapped
- arcan-wrapped
- arcan.dev
- arcan.lib
- arcan.man
- cat9-wrapped
- durden-wrapped
- evolutionWithPlugins
- gscan2pdf
- gscan2pdf.man
- khoj
- khoj.dist
- perl538Packages.ImageOCRTesseract
- perl538Packages.ImageOCRTesseract.devdoc
- perl540Packages.ImageOCRTesseract
- perl540Packages.ImageOCRTesseract.devdoc
- pipeworld-wrapped
- prio-wrapped
- private-gpt
- private-gpt.dist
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
- spamassassin
- spamassassin.devdoc
- xarcan

  :x: 3 packages failed to build:

- paperless-ngx
- python311Packages.pdf2docx
- python311Packages.pdf2docx.dist

  :white_check_mark: 45 packages built:

- browsr
- browsr.dist
- ccextractor
- invoice2data
- invoice2data.dist
- manga-cli
- mcomix
- mcomix.dist
- ocrmypdf (python312Packages.ocrmypdf)
- ocrmypdf.dist (python312Packages.ocrmypdf.dist)
- python311Packages.layoutparser
- python311Packages.layoutparser.dist
- python311Packages.llama-index
- python311Packages.llama-index-readers-file
- python311Packages.llama-index-readers-file.dist
- python311Packages.llama-index-readers-s3
- python311Packages.llama-index-readers-s3.dist
- python311Packages.llama-index.dist
- python311Packages.ocrmypdf
- python311Packages.ocrmypdf.dist
- python311Packages.pymupdf
- python311Packages.pymupdf.dist
- python311Packages.pytesseract
- python311Packages.pytesseract.dist
- python311Packages.pytikz-allefeld
- python311Packages.pytikz-allefeld.dist
- python311Packages.videocr
- python311Packages.videocr.dist
- python312Packages.layoutparser
- python312Packages.layoutparser.dist
- python312Packages.pdf2docx
- python312Packages.pdf2docx.dist
- python312Packages.pymupdf
- python312Packages.pymupdf.dist
- python312Packages.pytesseract
- python312Packages.pytesseract.dist
- python312Packages.pytikz-allefeld
- python312Packages.pytikz-allefeld.dist
- python312Packages.videocr
- python312Packages.videocr.dist
- termpdfpy
- termpdfpy.dist
- tesseract (tesseract5)
- vimPlugins.openscad-nvim
- zathura

---
### `aarch64-darwin`

  :fast_forward: 41 packages marked as broken and skipped:

- almanah
- arcan
- arcan-all-wrapped
- arcan-wrapped
- arcan.dev
- arcan.lib
- arcan.man
- cat9-wrapped
- durden-wrapped
- evolutionWithPlugins
- gscan2pdf
- gscan2pdf.man
- khoj
- khoj.dist
- perl538Packages.ImageOCRTesseract
- perl538Packages.ImageOCRTesseract.devdoc
- perl540Packages.ImageOCRTesseract
- perl540Packages.ImageOCRTesseract.devdoc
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
- spamassassin
- spamassassin.devdoc
- xarcan

  :x: 19 packages failed to build:

- browsr
- browsr.dist
- mcomix
- mcomix.dist
- paperless-ngx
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
- termpdfpy
- termpdfpy.dist

  :white_check_mark: 23 packages built:

- ccextractor
- invoice2data
- invoice2data.dist
- manga-cli
- ocrmypdf (python312Packages.ocrmypdf)
- ocrmypdf.dist (python312Packages.ocrmypdf.dist)
- python311Packages.layoutparser
- python311Packages.layoutparser.dist
- python311Packages.ocrmypdf
- python311Packages.ocrmypdf.dist
- python311Packages.pytesseract
- python311Packages.pytesseract.dist
- python311Packages.videocr
- python311Packages.videocr.dist
- python312Packages.layoutparser
- python312Packages.layoutparser.dist
- python312Packages.pytesseract
- python312Packages.pytesseract.dist
- python312Packages.videocr
- python312Packages.videocr.dist
- tesseract (tesseract5)
- vimPlugins.openscad-nvim
- zathura
