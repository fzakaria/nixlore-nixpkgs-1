From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] tesseract: ensure fixupPhase is run, e.g. ensuring library codesigning on darwin
Date: Sun, 29 Dec 2024 16:04:03 +0000
Message-ID: <367588.c2564768144@nixpkgs.nixlore.dev>
In-Reply-To: <367588@nixpkgs.nixlore.dev>
References: <367588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367588#issuecomment-2564768144
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 367588`

---
### `aarch64-darwin`

  :fast_forward: 49 packages marked as broken and skipped:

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
- python311Packages.paperwork-backend
- python311Packages.paperwork-backend.dist
- python311Packages.paperwork-shell
- python311Packages.paperwork-shell.dist
- python311Packages.private-gpt
- python311Packages.private-gpt.dist
- python312Packages.llama-index
- python312Packages.llama-index-readers-file
- python312Packages.llama-index-readers-file.dist
- python312Packages.llama-index-readers-s3
- python312Packages.llama-index-readers-s3.dist
- python312Packages.llama-index.dist
- python312Packages.paperwork-backend
- python312Packages.paperwork-backend.dist
- python312Packages.paperwork-shell
- python312Packages.paperwork-shell.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist
- spamassassin
- spamassassin.devdoc
- xarcan

  :x: 2 packages failed to build:

- python311Packages.pdf2docx
- python311Packages.pdf2docx.dist

  :white_check_mark: 55 packages built:

- browsr
- browsr.dist
- cardimpose (python312Packages.cardimpose)
- cardimpose.dist (python312Packages.cardimpose.dist)
- ccextractor
- invoice2data
- invoice2data.dist
- manga-cli
- mcomix
- mcomix.dist
- normcap
- normcap.dist
- ocrmypdf (python312Packages.ocrmypdf)
- ocrmypdf.dist (python312Packages.ocrmypdf.dist)
- paperless-ngx
- python311Packages.cardimpose
- python311Packages.cardimpose.dist
- python311Packages.layoutparser
- python311Packages.layoutparser.dist
- python311Packages.ocrmypdf
- python311Packages.ocrmypdf.dist
- python311Packages.pymupdf
- python311Packages.pymupdf.dist
- python311Packages.pyocr
- python311Packages.pyocr.dist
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
- python312Packages.pyocr
- python312Packages.pyocr.dist
- python312Packages.pytesseract
- python312Packages.pytesseract.dist
- python312Packages.pytikz-allefeld
- python312Packages.pytikz-allefeld.dist
- python312Packages.videocr
- python312Packages.videocr.dist
- qt-box-editor
- subtitleedit
- termpdfpy
- termpdfpy.dist
- tesseract (tesseract5)
- tesseract3
- tesseract4
- vimPlugins.openscad-nvim
- vobsub2srt
- zathura
