From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.pdfminer-six: 20240706 -> 20250506
Date: Sun, 08 Jun 2025 21:39:18 +0000
Message-ID: <409226.c2954288195@nixpkgs.nixlore.dev>
In-Reply-To: <409226@nixpkgs.nixlore.dev>
References: <409226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409226#issuecomment-2954288195
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 409226`
Commit: `aca0854161bf32791c545bd50d3eb7de0676ab32`

---
### `x86_64-linux`

  :x: 15 packages failed to build:

- python312Packages.layoutparser
- python312Packages.layoutparser.dist
- python312Packages.pdfplumber
- python312Packages.pdfplumber.dist
- python312Packages.unstructured-inference
- python312Packages.unstructured-inference.dist
- python313Packages.layoutparser
- python313Packages.layoutparser.dist
- python313Packages.pdfplumber
- python313Packages.pdfplumber.dist
- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist
- tocpdf
- tocpdf.dist
- unstructured-api

  :white_check_mark: 57 packages built:

- diffoscope
- diffoscope.dist
- diffoscope.man
- invoice2data
- invoice2data.dist
- iocsearcher (python312Packages.iocsearcher)
- iocsearcher.dist (python312Packages.iocsearcher.dist)
- ocrmypdf (python312Packages.ocrmypdf)
- ocrmypdf.dist (python312Packages.ocrmypdf.dist)
- open-webui
- open-webui.dist
- paperless-ngx
- paperless-ngx.dist
- pdfannots
- pdfannots.dist
- pdfminer (python312Packages.pdfminer-six)
- pdfminer.dist (python312Packages.pdfminer-six.dist)
- pdftitle
- pdftitle.dist
- python312Packages.camelot
- python312Packages.camelot.dist
- python312Packages.extractcode
- python312Packages.extractcode.dist
- python312Packages.fpdf2
- python312Packages.fpdf2.dist
- python312Packages.markitdown
- python312Packages.markitdown.dist
- python312Packages.py-pdf-parser
- python312Packages.py-pdf-parser.dist
- python312Packages.scancode-toolkit
- python312Packages.scancode-toolkit.dist
- python312Packages.typecode
- python312Packages.typecode.dist
- python313Packages.camelot
- python313Packages.camelot.dist
- python313Packages.extractcode
- python313Packages.extractcode.dist
- python313Packages.fpdf2
- python313Packages.fpdf2.dist
- python313Packages.iocsearcher
- python313Packages.iocsearcher.dist
- python313Packages.markitdown
- python313Packages.markitdown.dist
- python313Packages.ocrmypdf
- python313Packages.ocrmypdf.dist
- python313Packages.pdfminer-six
- python313Packages.pdfminer-six.dist
- python313Packages.py-pdf-parser
- python313Packages.py-pdf-parser.dist
- python313Packages.scancode-toolkit
- python313Packages.scancode-toolkit.dist
- python313Packages.typecode
- python313Packages.typecode.dist
- rlama
- setzer
- visidata
- visidata.dist

---

Error logs: `x86_64-linux`

python312Packages.pdfplumber
<pre>pdfplumber/display.py                155      0   100%
pdfplumber/page.py                   363      4    99%
pdfplumber/pdf.py                    108      0   100%
pdfplumber/repair.py                  28      0   100%
pdfplumber/structure.py              310      0   100%
pdfplumber/table.py                  329      0   100%
pdfplumber/utils/__init__.py           5      0   100%
pdfplumber/utils/clustering.py        38      0   100%
pdfplumber/utils/generic.py           11      0   100%
pdfplumber/utils/geometry.py         128      0   100%
pdfplumber/utils/pdfinternals.py      51      0   100%
pdfplumber/utils/text.py             315      0   100%
------------------------------------------------------
TOTAL                               2117     77    96%
Coverage XML written to file coverage.xml
=========================== short test summary info ============================
FAILED tests/test_convert.py::Test::test_cli_csv - assert 'char,1,45.83...(0,)",,,Y,,1,' == 'char,1,45.83...0,,,,,,,Y,,1,'
FAILED tests/test_convert.py::Test::test_cli_csv_exclude - assert 'char,1,45.83..."(0,)",,Y,,1,' == 'char,1,45.83....0,,,,,,Y,,1,'
FAILED tests/test_convert.py::Test::test_csv - assert 'char,1,45.83...(0,)",,,Y,,1,' == 'char,1,45.83...0,,,,,,,Y,,1,'
================== 3 failed, 165 passed in 207.37s (0:03:27) ===================</pre>

python313Packages.pdfplumber
<pre>pdfplumber/display.py                155      0   100%
pdfplumber/page.py                   363      4    99%
pdfplumber/pdf.py                    108      0   100%
pdfplumber/repair.py                  28      0   100%
pdfplumber/structure.py              310      0   100%
pdfplumber/table.py                  329      0   100%
pdfplumber/utils/__init__.py           5      0   100%
pdfplumber/utils/clustering.py        38      0   100%
pdfplumber/utils/generic.py           11      0   100%
pdfplumber/utils/geometry.py         128      0   100%
pdfplumber/utils/pdfinternals.py      51      0   100%
pdfplumber/utils/text.py             315      0   100%
------------------------------------------------------
TOTAL                               2117     77    96%
Coverage XML written to file coverage.xml
=========================== short test summary info ============================
FAILED tests/test_convert.py::Test::test_cli_csv - assert 'char,1,45.83...(0,)",,,Y,,1,' == 'char,1,45.83...0,,,,,,,Y,,1,'
FAILED tests/test_convert.py::Test::test_cli_csv_exclude - assert 'char,1,45.83..."(0,)",,Y,,1,' == 'char,1,45.83....0,,,,,,Y,,1,'
FAILED tests/test_convert.py::Test::test_csv - assert 'char,1,45.83...(0,)",,,Y,,1,' == 'char,1,45.83...0,,,,,,,Y,,1,'
================== 3 failed, 165 passed in 184.72s (0:03:04) ===================</pre>
