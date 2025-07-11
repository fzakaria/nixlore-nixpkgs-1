From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] libzmf: fix build
Date: Fri, 11 Jul 2025 14:44:52 +0000
Message-ID: <424320.c3062605081@nixpkgs.nixlore.dev>
In-Reply-To: <424320@nixpkgs.nixlore.dev>
References: <424320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424320#issuecomment-3062605081
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 424320`

Logs: https://github.com/liberodark/nixpkgs-review-gha/actions/runs/16221709034

---
### `x86_64-linux`

  :x: 27 packages failed to build:

- collabora-online
- gotenberg
- libreoffice (libreoffice-still)
- libreoffice-collabora
- libreoffice-fresh
- libreoffice-fresh-unwrapped
- libreoffice-qt (libreoffice-qt-still)
- libreoffice-qt-fresh
- libreoffice-qt-fresh-unwrapped
- libreoffice-qt-unwrapped (libreoffice-qt-still-unwrapped, libreoffice-qt6-still-unwrapped)
- libreoffice-qt6 (libreoffice-qt6-still)
- libreoffice-qt6-fresh
- libreoffice-qt6-fresh-unwrapped
- libreoffice-qt6-unwrapped
- libreoffice-unwrapped (libreoffice-still-unwrapped)
- lomiri.lomiri-docviewer-app
- paperwork
- paperwork.dist
- python312Packages.paperwork-backend
- python312Packages.paperwork-backend.dist
- python312Packages.paperwork-shell
- python312Packages.paperwork-shell.dist
- python313Packages.paperwork-backend
- python313Packages.paperwork-backend.dist
- python313Packages.paperwork-shell
- python313Packages.paperwork-shell.dist
- unoconv

  :white_check_mark: 1 package built:

- libzmf

---

Error logs: `x86_64-linux`

libreoffice-qt-unwrapped
<pre>[SPP] scp2/source/draw/file_draw
[SPP] scp2/source/draw/module_draw
[SPP] scp2/source/extensions/file_extensions
[SPP] scp2/source/extensions/module_extensions
[SPP] scp2/source/graphicfilter/file_graphicfilter
[SPP] scp2/source/graphicfilter/module_graphicfilter
[SPP] scp2/source/impress/file_impress
[SPP] scp2/source/impress/module_ogltrans
[SPP] scp2/source/impress/module_impress
[SPP] scp2/source/math/file_math
[SPP] scp2/source/math/module_math
[SPP] scp2/source/onlineupdate/file_onlineupdate
[SPP] scp2/source/onlineupdate/module_onlineupdate
[SPP] scp2/source/ooo/common_brand
[SPP] scp2/source/ooo/directory_ooo
[SPP] scp2/source/ooo/directory_ooo_macosx
[SPP] scp2/source/ooo/file_extra_ooo
[SPP] scp2/source/ooo/file_library_ooo
[SPP] scp2/source/ooo/file_ooo
[SPP] scp2/source/ooo/installation_ooo</pre>

libreoffice-qt6-unwrapped
<pre>[UIC] modules/dbreport
[UIC] modules/scalc
[UIC] modules/sdraw
[UIC] modules/simpress
[UIC] modules/smath
[UIC] modules/sglobal
[UIC] modules/sweb
[UIC] modules/swform
[UIC] modules/swreport
[UIC] modules/swriter
[UIC] modules/swxform
[CUS] sw/source/writerfilter
[PKG] extras_templates
[PKG] extras_tplpresnt
[PKG] extras_tplwizard
[PKG] autotextshare_ar
[PKG] autotextshare_ca
[PKG] autotextshare_cs
[PKG] autotextshare_da
[PKG] autotextshare_de</pre>

libreoffice-unwrapped
<pre>[SPP] scp2/source/onlineupdate/file_onlineupdate
[SPP] scp2/source/onlineupdate/module_onlineupdate
[SPP] scp2/source/ooo/common_brand
[SPP] scp2/source/ooo/directory_ooo
[SPP] scp2/source/ooo/directory_ooo_macosx
[SPP] scp2/source/ooo/file_extra_ooo
[SPP] scp2/source/ooo/file_library_ooo
[SPP] scp2/source/ooo/file_ooo
[SPP] scp2/source/ooo/installation_ooo
[SPP] scp2/source/ooo/module_help_template
[SPP] scp2/source/ooo/module_hidden_ooo
[SPP] scp2/source/ooo/module_lang_template
[SPP] scp2/source/ooo/profileitem_ooo
[SPP] scp2/source/ooo/scpaction_ooo
[SPP] scp2/source/ooo/module_libreofficekit
[SPP] scp2/source/ooo/module_helppack
[SPP] scp2/source/ooo/module_langpack
[SPP] scp2/source/ooo/module_ooo
[SPP] scp2/source/ooo/module_systemint
[SPP] scp2/source/ooo/module_pdfimport</pre>

---
### `aarch64-linux`

  :x: 27 packages failed to build:

- collabora-online
- gotenberg
- libreoffice (libreoffice-still)
- libreoffice-collabora
- libreoffice-fresh
- libreoffice-fresh-unwrapped
- libreoffice-qt (libreoffice-qt-still)
- libreoffice-qt-fresh
- libreoffice-qt-fresh-unwrapped
- libreoffice-qt-unwrapped (libreoffice-qt-still-unwrapped, libreoffice-qt6-still-unwrapped)
- libreoffice-qt6 (libreoffice-qt6-still)
- libreoffice-qt6-fresh
- libreoffice-qt6-fresh-unwrapped
- libreoffice-qt6-unwrapped
- libreoffice-unwrapped (libreoffice-still-unwrapped)
- lomiri.lomiri-docviewer-app
- paperwork
- paperwork.dist
- python312Packages.paperwork-backend
- python312Packages.paperwork-backend.dist
- python312Packages.paperwork-shell
- python312Packages.paperwork-shell.dist
- python313Packages.paperwork-backend
- python313Packages.paperwork-backend.dist
- python313Packages.paperwork-shell
- python313Packages.paperwork-shell.dist
- unoconv

  :white_check_mark: 1 package built:

- libzmf

---

Error logs: `aarch64-linux`

libreoffice-qt-unwrapped
<pre>[SPP] scp2/source/gnome/file_gnome
[SPP] scp2/source/gnome/module_gnome
[SPP] scp2/source/kde/module_kde
[RDB] scriptproviderforbeanshell
[RDB] scriptproviderforjavascript
[MOD] setup_native
[MOD] solenv
[MOD] soltools
[LNK] Library/libpdfiumlo.so
[CXX] workdir/UnpackedTarball/zxing/core/src/aztec/AZDecoder.cpp
[CXX] workdir/UnpackedTarball/zxing/core/src/aztec/AZDetector.cpp
[CXX] workdir/UnpackedTarball/zxing/core/src/aztec/AZEncoder.cpp
[CXX] workdir/UnpackedTarball/zxing/core/src/aztec/AZHighLevelEncoder.cpp
[CXX] workdir/UnpackedTarball/zxing/core/src/aztec/AZReader.cpp
[CXX] workdir/UnpackedTarball/zxing/core/src/aztec/AZToken.cpp
[CXX] workdir/UnpackedTarball/zxing/core/src/aztec/AZWriter.cpp
[CXX] workdir/UnpackedTarball/zxing/core/src/BarcodeFormat.cpp
[CXX] workdir/UnpackedTarball/zxing/core/src/BinaryBitmap.cpp
[CXX] workdir/UnpackedTarball/zxing/core/src/BitArray.cpp
[CXX] workdir/UnpackedTarball/zxing/core/src/BitMatrix.cpp</pre>

libreoffice-qt6-unwrapped
<pre>[SPP] scp2/source/python/file_python
[SPP] scp2/source/python/file_python_librelogo
[SPP] scp2/source/python/module_python
[SPP] scp2/source/python/module_python_librelogo
[SPP] scp2/source/spsupp/module_spsupp
[SPP] scp2/source/ooo/ure
[SPP] scp2/source/writer/file_writer
[SPP] scp2/source/writer/module_writer
[SPP] scp2/source/xsltfilter/file_xsltfilter
[SPP] scp2/source/xsltfilter/module_xsltfilter
[SPP] scp2/source/gnome/file_gnome
[SPP] scp2/source/gnome/module_gnome
[SPP] scp2/source/kde/module_kde
[RDB] scriptproviderforbeanshell
[RDB] scriptproviderforjavascript
[MOD] setup_native
[MOD] solenv
[MOD] soltools
[LNK] Library/libpdfiumlo.so
[CXX] workdir/UnpackedTarball/zxing/core/src/aztec/AZDecoder.cpp</pre>

libreoffice-unwrapped
<pre>[SPP] scp2/source/calc/module_calc
[SPP] scp2/source/draw/file_draw
[SPP] scp2/source/draw/module_draw
[SPP] scp2/source/extensions/file_extensions
[SPP] scp2/source/extensions/module_extensions
[SPP] scp2/source/graphicfilter/file_graphicfilter
[SPP] scp2/source/graphicfilter/module_graphicfilter
[SPP] scp2/source/impress/file_impress
[SPP] scp2/source/impress/module_ogltrans
[SPP] scp2/source/impress/module_impress
[SPP] scp2/source/math/file_math
[SPP] scp2/source/math/module_math
[SPP] scp2/source/onlineupdate/file_onlineupdate
[SPP] scp2/source/onlineupdate/module_onlineupdate
[SPP] scp2/source/ooo/common_brand
[SPP] scp2/source/ooo/directory_ooo
[SPP] scp2/source/ooo/directory_ooo_macosx
[SPP] scp2/source/ooo/file_extra_ooo
[SPP] scp2/source/ooo/file_library_ooo
[SPP] scp2/source/ooo/file_ooo</pre>

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- libzmf

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- libzmf
