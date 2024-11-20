From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tesseract: 5.3.4 -> 5.5.0
Date: Wed, 20 Nov 2024 23:27:01 +0000
Message-ID: <353902.c2489743767@nixpkgs.nixlore.dev>
In-Reply-To: <353902@nixpkgs.nixlore.dev>
References: <353902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353902#issuecomment-2489743767
X-GitHub-Login: PatrickDaG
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

  :x: 24 packages failed to build:

- gnome-frog
- k2pdfopt
- private-gpt
- private-gpt.dist
- python311Packages.layoutparser
- python311Packages.layoutparser.dist
- python311Packages.pytesseract
- python311Packages.pytesseract.dist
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
- python312Packages.private-gpt
- python312Packages.private-gpt.dist
- python312Packages.pytesseract
- python312Packages.pytesseract.dist
- python312Packages.videocr
- python312Packages.videocr.dist

  :white_check_mark: 71 packages built:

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
- gscan2pdf
- gscan2pdf.man
- invoice2data
- invoice2data.dist
- kdePackages.skanpage
- kdePackages.skanpage.debug
- kdePackages.skanpage.dev
- kdePackages.skanpage.devtools
- libsForQt5.mauikit-imagetools
- libsForQt5.pix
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
- python311Packages.pytikz-allefeld
- python311Packages.pytikz-allefeld.dist
- python312Packages.pdf2docx
- python312Packages.pdf2docx.dist
- python312Packages.pymupdf
- python312Packages.pymupdf.dist
- python312Packages.pytikz-allefeld
- python312Packages.pytikz-allefeld.dist
- spamassassin
- spamassassin.devdoc
- termpdfpy
- termpdfpy.dist
- tesseract
- textsnatcher
- tika
- vimPlugins.openscad-nvim
- xarcan
- zathura

Quite a lot of the failures are related to pytesseract, where the bug is [upstream](https://github.com/madmaze/pytesseract/pull/559). Hopefully that gets merged soon, then I can see what's left and try and fix those.
