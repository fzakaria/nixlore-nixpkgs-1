From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.ghostscript: init at 0.7
Date: Thu, 24 Apr 2025 18:00:49 +0000
Message-ID: <401502.c2828461476@nixpkgs.nixlore.dev>
In-Reply-To: <401502@nixpkgs.nixlore.dev>
References: <401502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401502#issuecomment-2828461476
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 401502`

---
### `x86_64-linux`

  :fast_forward: 6 packages marked as broken and skipped:

- froide
- froide-govplan
- froide-govplan.dist
- froide.dist
- python312Packages.froide
- python312Packages.froide.dist

  :x: 58 packages failed to build:

- img2pdf (python312Packages.img2pdf)
- img2pdf.dist (python312Packages.img2pdf.dist)
- manga-cli
- md2pdf (python312Packages.md2pdf)
- md2pdf.dist (python312Packages.md2pdf.dist)
- nhentai
- nhentai.dist
- ocrmypdf (python312Packages.ocrmypdf)
- ocrmypdf.dist (python312Packages.ocrmypdf.dist)
- paperless-ngx
- paperless-ngx.dist
- pdfarranger
- pdfarranger.dist
- python312Packages.dnachisel
- python312Packages.dnachisel.dist
- python312Packages.flametree
- python312Packages.flametree.dist
- python312Packages.layoutparser
- python312Packages.layoutparser.dist
- python312Packages.pdfplumber
- python312Packages.pdfplumber.dist
- python312Packages.presenterm-export
- python312Packages.presenterm-export.dist
- python312Packages.pydyf
- python312Packages.pydyf.dist
- trytond (python312Packages.trytond)
- trytond.dist (python312Packages.trytond.dist)
- python312Packages.unstructured-inference
- python312Packages.unstructured-inference.dist
- python312Packages.weasyprint
- python312Packages.weasyprint.dist
- python313Packages.dnachisel
- python313Packages.dnachisel.dist
- python313Packages.flametree
- python313Packages.flametree.dist
- python313Packages.img2pdf
- python313Packages.img2pdf.dist
- python313Packages.layoutparser
- python313Packages.layoutparser.dist
- python313Packages.md2pdf
- python313Packages.md2pdf.dist
- python313Packages.ocrmypdf
- python313Packages.ocrmypdf.dist
- python313Packages.pdfplumber
- python313Packages.pdfplumber.dist
- python313Packages.presenterm-export
- python313Packages.presenterm-export.dist
- python313Packages.pydyf
- python313Packages.pydyf.dist
- python313Packages.trytond
- python313Packages.trytond.dist
- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist
- python313Packages.weasyprint
- python313Packages.weasyprint.dist
- tocpdf
- tocpdf.dist
- unstructured-api

  :white_check_mark: 4 packages built:

- python312Packages.ghostscript
- python312Packages.ghostscript.dist
- python313Packages.ghostscript
- python313Packages.ghostscript.dist

---
### `aarch64-linux`

  :fast_forward: 6 packages marked as broken and skipped:

- froide
- froide-govplan
- froide-govplan.dist
- froide.dist
- python312Packages.froide
- python312Packages.froide.dist

  :x: 53 packages failed to build:

- img2pdf (python312Packages.img2pdf)
- img2pdf.dist (python312Packages.img2pdf.dist)
- manga-cli
- md2pdf (python312Packages.md2pdf)
- md2pdf.dist (python312Packages.md2pdf.dist)
- nhentai
- nhentai.dist
- ocrmypdf (python312Packages.ocrmypdf)
- ocrmypdf.dist (python312Packages.ocrmypdf.dist)
- paperless-ngx
- paperless-ngx.dist
- pdfarranger
- pdfarranger.dist
- python312Packages.dnachisel
- python312Packages.dnachisel.dist
- python312Packages.flametree
- python312Packages.flametree.dist
- python312Packages.layoutparser
- python312Packages.layoutparser.dist
- python312Packages.pdfplumber
- python312Packages.pdfplumber.dist
- python312Packages.presenterm-export
- python312Packages.presenterm-export.dist
- python312Packages.pydyf
- python312Packages.pydyf.dist
- trytond (python312Packages.trytond)
- trytond.dist (python312Packages.trytond.dist)
- python312Packages.weasyprint
- python312Packages.weasyprint.dist
- python313Packages.dnachisel
- python313Packages.dnachisel.dist
- python313Packages.flametree
- python313Packages.flametree.dist
- python313Packages.img2pdf
- python313Packages.img2pdf.dist
- python313Packages.layoutparser
- python313Packages.layoutparser.dist
- python313Packages.md2pdf
- python313Packages.md2pdf.dist
- python313Packages.ocrmypdf
- python313Packages.ocrmypdf.dist
- python313Packages.pdfplumber
- python313Packages.pdfplumber.dist
- python313Packages.presenterm-export
- python313Packages.presenterm-export.dist
- python313Packages.pydyf
- python313Packages.pydyf.dist
- python313Packages.trytond
- python313Packages.trytond.dist
- python313Packages.weasyprint
- python313Packages.weasyprint.dist
- tocpdf
- tocpdf.dist

  :white_check_mark: 4 packages built:

- python312Packages.ghostscript
- python312Packages.ghostscript.dist
- python313Packages.ghostscript
- python313Packages.ghostscript.dist

---
### `x86_64-darwin`

  :fast_forward: 14 packages marked as broken and skipped:

- froide
- froide-govplan
- froide-govplan.dist
- froide.dist
- paperless-ngx
- paperless-ngx.dist
- python312Packages.froide
- python312Packages.froide.dist
- python312Packages.trytond
- python312Packages.trytond.dist
- python313Packages.trytond
- python313Packages.trytond.dist
- trytond
- trytond.dist

  :x: 56 packages failed to build:

- img2pdf (python312Packages.img2pdf)
- img2pdf.dist (python312Packages.img2pdf.dist)
- manga-cli
- md2pdf (python312Packages.md2pdf)
- md2pdf.dist (python312Packages.md2pdf.dist)
- nhentai
- nhentai.dist
- ocrmypdf (python312Packages.ocrmypdf)
- ocrmypdf.dist (python312Packages.ocrmypdf.dist)
- pdfarranger
- pdfarranger.dist
- python312Packages.dnachisel
- python312Packages.dnachisel.dist
- python312Packages.flametree
- python312Packages.flametree.dist
- python312Packages.ghostscript
- python312Packages.ghostscript.dist
- python312Packages.layoutparser
- python312Packages.layoutparser.dist
- python312Packages.pdfplumber
- python312Packages.pdfplumber.dist
- python312Packages.presenterm-export
- python312Packages.presenterm-export.dist
- python312Packages.pydyf
- python312Packages.pydyf.dist
- python312Packages.unstructured-inference
- python312Packages.unstructured-inference.dist
- python312Packages.weasyprint
- python312Packages.weasyprint.dist
- python313Packages.dnachisel
- python313Packages.dnachisel.dist
- python313Packages.flametree
- python313Packages.flametree.dist
- python313Packages.ghostscript
- python313Packages.ghostscript.dist
- python313Packages.img2pdf
- python313Packages.img2pdf.dist
- python313Packages.layoutparser
- python313Packages.layoutparser.dist
- python313Packages.md2pdf
- python313Packages.md2pdf.dist
- python313Packages.ocrmypdf
- python313Packages.ocrmypdf.dist
- python313Packages.pdfplumber
- python313Packages.pdfplumber.dist
- python313Packages.presenterm-export
- python313Packages.presenterm-export.dist
- python313Packages.pydyf
- python313Packages.pydyf.dist
- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist
- python313Packages.weasyprint
- python313Packages.weasyprint.dist
- tocpdf
- tocpdf.dist
- unstructured-api

---
### `aarch64-darwin`

  :fast_forward: 14 packages marked as broken and skipped:

- froide
- froide-govplan
- froide-govplan.dist
- froide.dist
- paperless-ngx
- paperless-ngx.dist
- python312Packages.froide
- python312Packages.froide.dist
- python312Packages.trytond
- python312Packages.trytond.dist
- python313Packages.trytond
- python313Packages.trytond.dist
- trytond
- trytond.dist

  :x: 56 packages failed to build:

- img2pdf (python312Packages.img2pdf)
- img2pdf.dist (python312Packages.img2pdf.dist)
- manga-cli
- md2pdf (python312Packages.md2pdf)
- md2pdf.dist (python312Packages.md2pdf.dist)
- nhentai
- nhentai.dist
- ocrmypdf (python312Packages.ocrmypdf)
- ocrmypdf.dist (python312Packages.ocrmypdf.dist)
- pdfarranger
- pdfarranger.dist
- python312Packages.dnachisel
- python312Packages.dnachisel.dist
- python312Packages.flametree
- python312Packages.flametree.dist
- python312Packages.ghostscript
- python312Packages.ghostscript.dist
- python312Packages.layoutparser
- python312Packages.layoutparser.dist
- python312Packages.pdfplumber
- python312Packages.pdfplumber.dist
- python312Packages.presenterm-export
- python312Packages.presenterm-export.dist
- python312Packages.pydyf
- python312Packages.pydyf.dist
- python312Packages.unstructured-inference
- python312Packages.unstructured-inference.dist
- python312Packages.weasyprint
- python312Packages.weasyprint.dist
- python313Packages.dnachisel
- python313Packages.dnachisel.dist
- python313Packages.flametree
- python313Packages.flametree.dist
- python313Packages.ghostscript
- python313Packages.ghostscript.dist
- python313Packages.img2pdf
- python313Packages.img2pdf.dist
- python313Packages.layoutparser
- python313Packages.layoutparser.dist
- python313Packages.md2pdf
- python313Packages.md2pdf.dist
- python313Packages.ocrmypdf
- python313Packages.ocrmypdf.dist
- python313Packages.pdfplumber
- python313Packages.pdfplumber.dist
- python313Packages.presenterm-export
- python313Packages.presenterm-export.dist
- python313Packages.pydyf
- python313Packages.pydyf.dist
- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist
- python313Packages.weasyprint
- python313Packages.weasyprint.dist
- tocpdf
- tocpdf.dist
- unstructured-api
