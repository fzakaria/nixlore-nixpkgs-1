From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] exiftool: add missing dependencies
Date: Sat, 26 Jul 2025 02:33:14 +0000
Message-ID: <368911.c3121024936@nixpkgs.nixlore.dev>
In-Reply-To: <368911@nixpkgs.nixlore.dev>
References: <368911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368911#issuecomment-3121024936
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 368911`

Logs: https://github.com/anthonyroussel/nixpkgs-review-gha/actions/runs/16532042826

---
### `x86_64-linux`

  :x: 10 packages failed to build:

- ansel
- mat2 (python313Packages.mat2)
- mat2.dist (python313Packages.mat2.dist)
- metadata-cleaner
- python312Packages.mat2
- python312Packages.mat2.dist
- styx
- styx.lib
- styx.themes
- tests.texlive.binaries

  :white_check_mark: 87 packages built:

- advi
- apostrophe
- art
- avrdude
- avrdudess
- blahtexml
- blahtexml.doc
- bluespec
- bluespec.doc
- digikam
- exiftool (perl540Packages.ImageExifTool)
- exiftool.devdoc (perl540Packages.ImageExifTool.devdoc)
- f2
- fastcap
- fastcap.doc
- fgallery
- gcstar
- geeqie
- go-away
- gotenberg
- hugin
- img2pdf (python313Packages.img2pdf)
- img2pdf.dist (python313Packages.img2pdf.dist)
- immich
- klipper-firmware
- klipper-flash
- manga-cli
- megapixels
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
- perl540Packages.IOCompressBrotli
- perl540Packages.IOCompressBrotli.devdoc
- phockup
- photofield
- photoprism
- pict-rs
- plakativ
- plakativ.dist
- python312Packages.img2pdf
- python312Packages.img2pdf.dist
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
- tests.texlive.allLanguages.etex
- tests.texlive.allLanguages.latex
- tests.texlive.allLanguages.luatex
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
- xyce
- xyce-parallel
- xyce-parallel.doc
- xyce.doc
- yosys-bluespec
- zettlr

---

Error logs: `x86_64-linux`

ansel
<pre>  in its INTERFACE_INCLUDE_DIRECTORIES.  Possible reasons include:

  * The path was deleted, renamed, or moved to another location.

  * An install or uninstall procedure did not complete successfully.

  * The installation package was faulty and references files it does not
  provide.

-- Generating done (9.9s)
CMake Warning:
  Manually-specified variables were not used by the project:

    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_POLICY_DEFAULT_CMP0025

CMake Generate step failed.  Build files cannot be regenerated correctly.</pre>

mat2
<pre>FAILED tests/test_libmat2.py::TestGetMeta::test_png - ValueError
FAILED tests/test_libmat2.py::TestGetMeta::test_svg - ValueError
FAILED tests/test_libmat2.py::TestGetMeta::test_tar - ValueError
FAILED tests/test_libmat2.py::TestGetMeta::test_tiff - ValueError
FAILED tests/test_libmat2.py::TestGetMeta::test_wav - ValueError
FAILED tests/test_libmat2.py::TestGetMeta::test_wmv - ValueError
FAILED tests/test_libmat2.py::TestGetMeta::test_zip - ValueError
FAILED tests/test_libmat2.py::TestCleaning::test_all_parametred - ValueError
FAILED tests/test_libmat2.py::TestCleaning::test_epub - ValueError
FAILED tests/test_libmat2.py::TestCleaningArchives::test_tar - ValueError
FAILED tests/test_libmat2.py::TestCleaningArchives::test_tarbz2 - ValueError
FAILED tests/test_libmat2.py::TestCleaningArchives::test_targz - ValueError
FAILED tests/test_libmat2.py::TestCleaningArchives::test_tarxz - ValueError
FAILED tests/test_libmat2.py::TestCleaningArchives::test_zip - ValueError
FAILED tests/test_libmat2.py::TestNoSandbox::test_avi_nosandbox - ValueError
FAILED tests/test_libmat2.py::TestNoSandbox::test_png_nosandbox - ValueError
FAILED tests/test_libmat2.py::TestComplexOfficeFiles::test_complex_pptx - AssertionError: False is not true
FAILED tests/test_lightweight_cleaning.py::TestLightWeightCleaning::test_all - ValueError
FAILED tests/test_lightweight_cleaning.py::TestLightWeightCleaning::test_exiftool_overwrite - AssertionError: False is not true
============ 50 failed, 75 passed, 12 warnings in 98.97s (0:01:38) =============</pre>

python312Packages.mat2
<pre>FAILED tests/test_libmat2.py::TestGetMeta::test_png - ValueError
FAILED tests/test_libmat2.py::TestGetMeta::test_svg - ValueError
FAILED tests/test_libmat2.py::TestGetMeta::test_tar - ValueError
FAILED tests/test_libmat2.py::TestGetMeta::test_tiff - ValueError
FAILED tests/test_libmat2.py::TestGetMeta::test_wav - ValueError
FAILED tests/test_libmat2.py::TestGetMeta::test_wmv - ValueError
FAILED tests/test_libmat2.py::TestGetMeta::test_zip - ValueError
FAILED tests/test_libmat2.py::TestCleaning::test_all_parametred - ValueError
FAILED tests/test_libmat2.py::TestCleaning::test_epub - ValueError
FAILED tests/test_libmat2.py::TestCleaningArchives::test_tar - ValueError
FAILED tests/test_libmat2.py::TestCleaningArchives::test_tarbz2 - ValueError
FAILED tests/test_libmat2.py::TestCleaningArchives::test_targz - ValueError
FAILED tests/test_libmat2.py::TestCleaningArchives::test_tarxz - ValueError
FAILED tests/test_libmat2.py::TestCleaningArchives::test_zip - ValueError
FAILED tests/test_libmat2.py::TestNoSandbox::test_avi_nosandbox - ValueError
FAILED tests/test_libmat2.py::TestNoSandbox::test_png_nosandbox - ValueError
FAILED tests/test_libmat2.py::TestComplexOfficeFiles::test_complex_pptx - AssertionError: False is not true
FAILED tests/test_lightweight_cleaning.py::TestLightWeightCleaning::test_all - ValueError
FAILED tests/test_lightweight_cleaning.py::TestLightWeightCleaning::test_exiftool_overwrite - AssertionError: False is not true
============ 50 failed, 75 passed, 12 warnings in 146.10s (0:02:26) ============</pre>

tests.texlive.binaries
<pre>failed 'optexcount --version' (exit code: 1)
  > SyntaxError: Non-UTF-8 code starting with '\x99' in file /nix/store/88iv2rx9jknqp326n1gpbxrwvp64ybc6-texlive-binaries/bin/optexcount on line 3, but no encoding declared; see https://peps.python.org/pep-0263/ for details
tested 462 binaries: 21 ignored, 2 broken, 1 failed</pre>

---
### `aarch64-linux`

  :x: 25 packages failed to build:

- ansel
- img2pdf (python313Packages.img2pdf)
- img2pdf.dist (python313Packages.img2pdf.dist)
- manga-cli
- mat2 (python313Packages.mat2)
- mat2.dist (python313Packages.mat2.dist)
- metadata-cleaner
- ocrmypdf (python313Packages.ocrmypdf)
- ocrmypdf.dist (python313Packages.ocrmypdf.dist)
- paperless-ngx
- paperless-ngx.dist
- pdfarranger
- pdfarranger.dist
- plakativ
- plakativ.dist
- python312Packages.img2pdf
- python312Packages.img2pdf.dist
- python312Packages.mat2
- python312Packages.mat2.dist
- python312Packages.ocrmypdf
- python312Packages.ocrmypdf.dist
- styx
- styx.lib
- styx.themes
- tests.texlive.binaries

  :white_check_mark: 67 packages built:

- advi
- apostrophe
- art
- avrdude
- avrdudess
- blahtexml
- blahtexml.doc
- bluespec
- bluespec.doc
- digikam
- exiftool (perl540Packages.ImageExifTool)
- exiftool.devdoc (perl540Packages.ImageExifTool.devdoc)
- f2
- fastcap
- fastcap.doc
- fgallery
- gcstar
- geeqie
- go-away
- gotenberg
- hugin
- immich
- klipper-firmware
- klipper-flash
- megapixels
- ne
- nuweb
- opentx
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
- tests.texlive.allLanguages.etex
- tests.texlive.allLanguages.latex
- tests.texlive.allLanguages.luatex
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

---

Error logs: `aarch64-linux`

ansel
<pre>  in its INTERFACE_INCLUDE_DIRECTORIES.  Possible reasons include:

  * The path was deleted, renamed, or moved to another location.

  * An install or uninstall procedure did not complete successfully.

  * The installation package was faulty and references files it does not
  provide.

-- Generating done (3.2s)
CMake Warning:
  Manually-specified variables were not used by the project:

    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_POLICY_DEFAULT_CMP0025

CMake Generate step failed.  Build files cannot be regenerated correctly.</pre>

img2pdf
<pre>----------------------------- Captured stderr call -----------------------------
WARNING: The convert command is deprecated in IMv7, use "magick" instead of "convert" or "magick convert"

1608 (0.446667)
=============================== warnings summary ===============================
src/img2pdf_test.py:111
  /build/source/src/img2pdf_test.py:111: UserWarning: imagemagick >= 6.9.10-12 not available, skipping certain checks...
    warnings.warn("imagemagick >= 6.9.10-12 not available, skipping certain checks...")

src/img2pdf_test.py:131
  /build/source/src/img2pdf_test.py:131: UserWarning: imagemagick has no jpeg 2000 support, skipping certain checks...
    warnings.warn("imagemagick has no jpeg 2000 support, skipping certain checks...")

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED src/img2pdf_test.py::test_png_rgba8[internal] - subprocess.CalledProcessError: Command '['compare', '-metric', 'AE', '/buil...
FAILED src/img2pdf_test.py::test_png_rgba8[pikepdf] - subprocess.CalledProcessError: Command '['compare', '-metric', 'AE', '/buil...
FAILED src/img2pdf_test.py::test_png_gray8a[internal] - subprocess.CalledProcessError: Command '['compare', '-metric', 'AE', '/buil...
FAILED src/img2pdf_test.py::test_png_gray8a[pikepdf] - subprocess.CalledProcessError: Command '['compare', '-metric', 'AE', '/buil...
= 4 failed, 312 passed, 24 skipped, 14 deselected, 2 warnings in 121.58s (0:02:01) =</pre>

mat2
<pre>FAILED tests/test_libmat2.py::TestGetMeta::test_png - ValueError
FAILED tests/test_libmat2.py::TestGetMeta::test_svg - ValueError
FAILED tests/test_libmat2.py::TestGetMeta::test_tar - ValueError
FAILED tests/test_libmat2.py::TestGetMeta::test_tiff - ValueError
FAILED tests/test_libmat2.py::TestGetMeta::test_wav - ValueError
FAILED tests/test_libmat2.py::TestGetMeta::test_wmv - ValueError
FAILED tests/test_libmat2.py::TestGetMeta::test_zip - ValueError
FAILED tests/test_libmat2.py::TestCleaning::test_all_parametred - ValueError
FAILED tests/test_libmat2.py::TestCleaning::test_epub - ValueError
FAILED tests/test_libmat2.py::TestCleaningArchives::test_tar - ValueError
FAILED tests/test_libmat2.py::TestCleaningArchives::test_tarbz2 - ValueError
FAILED tests/test_libmat2.py::TestCleaningArchives::test_targz - ValueError
FAILED tests/test_libmat2.py::TestCleaningArchives::test_tarxz - ValueError
FAILED tests/test_libmat2.py::TestCleaningArchives::test_zip - ValueError
FAILED tests/test_libmat2.py::TestNoSandbox::test_avi_nosandbox - ValueError
FAILED tests/test_libmat2.py::TestNoSandbox::test_png_nosandbox - ValueError
FAILED tests/test_libmat2.py::TestComplexOfficeFiles::test_complex_pptx - AssertionError: False is not true
FAILED tests/test_lightweight_cleaning.py::TestLightWeightCleaning::test_all - ValueError
FAILED tests/test_lightweight_cleaning.py::TestLightWeightCleaning::test_exiftool_overwrite - AssertionError: False is not true
============ 50 failed, 75 passed, 12 warnings in 79.24s (0:01:19) =============</pre>

python312Packages.img2pdf
<pre>----------------------------- Captured stderr call -----------------------------
WARNING: The convert command is deprecated in IMv7, use "magick" instead of "convert" or "magick convert"

1608 (0.446667)
=============================== warnings summary ===============================
src/img2pdf_test.py:111
  /build/source/src/img2pdf_test.py:111: UserWarning: imagemagick >= 6.9.10-12 not available, skipping certain checks...
    warnings.warn("imagemagick >= 6.9.10-12 not available, skipping certain checks...")

src/img2pdf_test.py:131
  /build/source/src/img2pdf_test.py:131: UserWarning: imagemagick has no jpeg 2000 support, skipping certain checks...
    warnings.warn("imagemagick has no jpeg 2000 support, skipping certain checks...")

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED src/img2pdf_test.py::test_png_rgba8[internal] - subprocess.CalledProcessError: Command '['compare', '-metric', 'AE', '/buil...
FAILED src/img2pdf_test.py::test_png_rgba8[pikepdf] - subprocess.CalledProcessError: Command '['compare', '-metric', 'AE', '/buil...
FAILED src/img2pdf_test.py::test_png_gray8a[internal] - subprocess.CalledProcessError: Command '['compare', '-metric', 'AE', '/buil...
FAILED src/img2pdf_test.py::test_png_gray8a[pikepdf] - subprocess.CalledProcessError: Command '['compare', '-metric', 'AE', '/buil...
= 4 failed, 312 passed, 24 skipped, 14 deselected, 2 warnings in 115.22s (0:01:55) =</pre>

python312Packages.mat2
<pre>FAILED tests/test_libmat2.py::TestGetMeta::test_png - ValueError
FAILED tests/test_libmat2.py::TestGetMeta::test_svg - ValueError
FAILED tests/test_libmat2.py::TestGetMeta::test_tar - ValueError
FAILED tests/test_libmat2.py::TestGetMeta::test_tiff - ValueError
FAILED tests/test_libmat2.py::TestGetMeta::test_wav - ValueError
FAILED tests/test_libmat2.py::TestGetMeta::test_wmv - ValueError
FAILED tests/test_libmat2.py::TestGetMeta::test_zip - ValueError
FAILED tests/test_libmat2.py::TestCleaning::test_all_parametred - ValueError
FAILED tests/test_libmat2.py::TestCleaning::test_epub - ValueError
FAILED tests/test_libmat2.py::TestCleaningArchives::test_tar - ValueError
FAILED tests/test_libmat2.py::TestCleaningArchives::test_tarbz2 - ValueError
FAILED tests/test_libmat2.py::TestCleaningArchives::test_targz - ValueError
FAILED tests/test_libmat2.py::TestCleaningArchives::test_tarxz - ValueError
FAILED tests/test_libmat2.py::TestCleaningArchives::test_zip - ValueError
FAILED tests/test_libmat2.py::TestNoSandbox::test_avi_nosandbox - ValueError
FAILED tests/test_libmat2.py::TestNoSandbox::test_png_nosandbox - ValueError
FAILED tests/test_libmat2.py::TestComplexOfficeFiles::test_complex_pptx - AssertionError: False is not true
FAILED tests/test_lightweight_cleaning.py::TestLightWeightCleaning::test_all - ValueError
FAILED tests/test_lightweight_cleaning.py::TestLightWeightCleaning::test_exiftool_overwrite - AssertionError: False is not true
============ 50 failed, 75 passed, 12 warnings in 84.12s (0:01:24) =============</pre>

tests.texlive.binaries
<pre>failed 'optexcount --version' (exit code: 1)
  > SyntaxError: Non-UTF-8 code starting with '\x99' in file /nix/store/9vfy6bx8qml6h9232971qq9c4m06g4yb-texlive-binaries/bin/optexcount on line 3, but no encoding declared; see https://peps.python.org/pep-0263/ for details
tested 462 binaries: 21 ignored, 2 broken, 1 failed</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 34 packages failed to build:

- advi
- blahtexml
- blahtexml.doc
- bluespec
- bluespec.doc
- metadata-cleaner
- ne
- nuweb
- ocrmypdf (python313Packages.ocrmypdf)
- ocrmypdf.dist (python313Packages.ocrmypdf.dist)
- python312Packages.ocrmypdf
- python312Packages.ocrmypdf.dist
- python312Packages.recoll
- recoll (python313Packages.recoll)
- recoll-nox
- styx
- styx.lib
- styx.themes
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
- yosys-bluespec

  :white_check_mark: 28 packages built:

- exiftool (perl540Packages.ImageExifTool)
- exiftool.devdoc (perl540Packages.ImageExifTool.devdoc)
- f2
- img2pdf (python313Packages.img2pdf)
- img2pdf.dist (python313Packages.img2pdf.dist)
- manga-cli
- mat2 (python313Packages.mat2)
- mat2.dist (python313Packages.mat2.dist)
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
- plakativ
- plakativ.dist
- python312Packages.img2pdf
- python312Packages.img2pdf.dist
- python312Packages.mat2
- python312Packages.mat2.dist
- python312Packages.pyexiftool
- python312Packages.pyexiftool.dist
- python313Packages.pyexiftool
- python313Packages.pyexiftool.dist

---

Error logs: `x86_64-darwin`

ocrmypdf
<pre>Executing pytestCheckPhase
pytest flags: -m pytest -k not\ \(TestDuplicateFilter\) --numprocesses=3
============================= test session starts ==============================
platform darwin -- Python 3.13.5, pytest-8.3.5, pluggy-1.6.0
rootdir: /nix/build/nix-build-python3.13-ocrmypdf-16.10.4.drv-7127-3405122791/source
configfile: pyproject.toml
testpaths: tests
plugins: hypothesis-6.131.17, xdist-3.6.1

created: 3/3 workers
initialized: 1/3 workers
initialized: 2/3 workers
initialized: 3/3 workers
ready: 1/3 workers
ready: 2/3 workers
ready: 3/3 workers
collecting: 1/3 workers
collecting: 2/3 workers
3 workers [376 items]
......ss...s.</pre>

python312Packages.ocrmypdf
<pre>============================= test session starts ==============================
platform darwin -- Python 3.12.11, pytest-8.3.5, pluggy-1.6.0
rootdir: /nix/build/nix-build-python3.12-ocrmypdf-16.10.4.drv-7127-3405122786/source
configfile: pyproject.toml
testpaths: tests
plugins: hypothesis-6.131.17, xdist-3.6.1

created: 3/3 workers
initialized: 1/3 workers
initialized: 2/3 workers
initialized: 3/3 workers
ready: 1/3 workers
ready: 2/3 workers
ready: 3/3 workers
collecting: 1/3 workers
collecting: 2/3 workers
3 workers [376 items]
......ss...s............x..........................x.s.................s [ 19%]
s.......................s..............................ssss........ssss. [ 38%]
.................................................</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 62 packages failed to build:

- advi
- blahtexml
- blahtexml.doc
- bluespec
- bluespec.doc
- exiftool (perl540Packages.ImageExifTool)
- exiftool.devdoc (perl540Packages.ImageExifTool.devdoc)
- f2
- img2pdf (python313Packages.img2pdf)
- img2pdf.dist (python313Packages.img2pdf.dist)
- manga-cli
- mat2 (python313Packages.mat2)
- mat2.dist (python313Packages.mat2.dist)
- metadata-cleaner
- ne
- nuweb
- ocrmypdf (python313Packages.ocrmypdf)
- ocrmypdf.dist (python313Packages.ocrmypdf.dist)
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
- plakativ
- plakativ.dist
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
- recoll-nox
- styx
- styx.lib
- styx.themes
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
- yosys-bluespec

---

Error logs: `aarch64-darwin`

perl538Packages.IOCompressBrotli
<pre>Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
check flags: SHELL=/nix/store/jg93ssisp2ybs513p4xx5277bq7vdcxb-bash-5.2p37/bin/bash VERBOSE=y test
"/nix/store/dnymkjk0arw0g4avn2mi3vn1kzlpalcd-perl-5.38.2/bin/perl" -MExtUtils::Command::MM -e 'cp_nonempty' -- Brotli.bs blib/arch/auto/IO/Compress/Brotli/Brotli.bs 644
PERL_DL_NONLAZY=1 "/nix/store/dnymkjk0arw0g4avn2mi3vn1kzlpalcd-perl-5.38.2/bin/perl" "-MExtUtils::Command::MM" "-MTest::Harness" "-e" "undef *Test::Harness::Switches; test_harness(0, 'blib/lib', 'blib/arch')" t/*.t
t/00-load.t ........
t/00-load.t ........ 1/2

t/00-load.t ........ ok
t/01-uncompress.t ..
t/01-uncompress.t .. 1/132

t/01-uncompress.t .. ok
t/02-roundtrip.t ...
t/02-roundtrip.t ... 1/126
t/02-roundtrip.t ... 14/126
t/02-roundtrip.t ... 18/126
t/02-roundtrip.t ... 20/126
t/02-roundtrip.t ... 38/126
t/02-roundtrip.t ... 61/126 </pre>

perl540Packages.IOCompressBrotli
<pre>Manifying 2 pod documents
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
check flags: SHELL=/nix/store/jg93ssisp2ybs513p4xx5277bq7vdcxb-bash-5.2p37/bin/bash VERBOSE=y test
"/nix/store/zx8fp7xlziqn0xysnjlcax46j929p7zl-perl-5.40.0/bin/perl" -MExtUtils::Command::MM -e 'cp_nonempty' -- Brotli.bs blib/arch/auto/IO/Compress/Brotli/Brotli.bs 644
PERL_DL_NONLAZY=1 "/nix/store/zx8fp7xlziqn0xysnjlcax46j929p7zl-perl-5.40.0/bin/perl" "-MExtUtils::Command::MM" "-MTest::Harness" "-e" "undef *Test::Harness::Switches; test_harness(0, 'blib/lib', 'blib/arch')" t/*.t
t/00-load.t ........
t/00-load.t ........ 1/2

t/00-load.t ........ ok
t/01-uncompress.t ..
t/01-uncompress.t .. 1/132

t/01-uncompress.t .. ok
t/02-roundtrip.t ...
t/02-roundtrip.t ... 1/126
t/02-roundtrip.t ... 14/126
t/02-roundtrip.t ... 18/126
t/02-roundtrip.t ... 24/126
t/02-roundtrip.t ... 38/126 </pre>
