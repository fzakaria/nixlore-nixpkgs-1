From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pypdfium2: 5.15.1 -> 5.15.2
Date: Sat, 12 Dec 2026 04:40:49 +0000
Message-ID: <597734.c7644602980@nixpkgs.nixlore.dev>
In-Reply-To: <597734@nixpkgs.nixlore.dev>
References: <597734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597734#issuecomment-7644602980
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 597734`
Commit: `403e97234d1e3a7d0c057cdad6d50c9a000a6e77`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- scantpaper

  ✅ 60 packages built:

- aclpubcheck
- adscan
- alpaca
- cgt-calc
- crewai
- docling
- docling-serve
- convertx
- kirocrew
- markitdown
- markitdown-mcp
- mealie
- ocrmypdf
- open-webui
- hindsight-api-slim
- pdfding
- pretix
- paperless-ngx
- python313Packages.camelot
- python313Packages.docling
- python313Packages.docling-jobkit
- python313Packages.docling-mcp
- python313Packages.docling-serve
- python313Packages.docling-slim
- python313Packages.fpdf2
- python313Packages.crewai
- python313Packages.layoutparser
- python313Packages.markitdown
- python313Packages.ocrmypdf
- python313Packages.opensfm
- python313Packages.paperless-ngx-erechnung
- python313Packages.pdfplumber
- python313Packages.pypdfium2
- python313Packages.llama-index-readers-docling
- python313Packages.unstructured-client
- python313Packages.unstructured-inference
- python314Packages.camelot
- python313Packages.unstructured
- python314Packages.docling
- python314Packages.docling-jobkit
- python314Packages.docling-mcp
- python314Packages.docling-serve
- python314Packages.docling-slim
- python314Packages.fpdf2
- python314Packages.layoutparser
- python314Packages.llama-index-readers-docling
- python314Packages.crewai
- python314Packages.ocrmypdf
- python314Packages.markitdown
- python314Packages.opensfm
- python314Packages.paperless-ngx-erechnung
- python314Packages.pdfplumber
- python314Packages.pypdfium2
- python314Packages.unstructured-client
- python314Packages.unstructured-inference
- python314Packages.unstructured
- smbcrawler
- tocpdf
- unstructured-api
- xsser

---
### `aarch64-darwin`

  ❌ 3 packages failed to build:

- mealie
- python313Packages.fpdf2
- python313Packages.ocrmypdf

  ✅ 44 packages built:

- aclpubcheck
- cgt-calc
- docling
- kirocrew
- markitdown
- markitdown-mcp
- ocrmypdf
- open-webui
- hindsight-api-slim
- pdfding
- python313Packages.camelot
- paperless-ngx
- python313Packages.docling
- python313Packages.docling-mcp
- python313Packages.docling-slim
- python313Packages.layoutparser
- python313Packages.llama-index-readers-docling
- python313Packages.markitdown
- python313Packages.paperless-ngx-erechnung
- python313Packages.pdfplumber
- python313Packages.pypdfium2
- python313Packages.unstructured
- python313Packages.unstructured-client
- python313Packages.unstructured-inference
- python314Packages.camelot
- python314Packages.docling
- python313Packages.docling-jobkit
- python314Packages.docling-mcp
- python314Packages.docling-slim
- python314Packages.fpdf2
- python314Packages.layoutparser
- python314Packages.llama-index-readers-docling
- python314Packages.markitdown
- python314Packages.ocrmypdf
- python314Packages.paperless-ngx-erechnung
- python314Packages.pdfplumber
- python314Packages.pypdfium2
- python314Packages.unstructured
- python314Packages.unstructured-client
- python314Packages.unstructured-inference
- smbcrawler
- tocpdf
- unstructured-api
- python314Packages.docling-jobkit

---

scantpaper
<pre>scantpaper/tests/test_imageview.py::test_imageview_draw
  /build/source/scantpaper/imageview.py:478: DeprecationWarning: Gtk.StyleContext.get_background_color is deprecated
    bgcol = style.get_background_color(Gtk.StateFlags.NORMAL)

scantpaper/tests/test_simplelist.py::test_error
  /build/source/scantpaper/simplelist.py:58: UserWarning: column type &#x27;new&#x27; has no &#x27;type&#x27; field; did you create a custom column type incorrectly?
  limping along with &#x27;&lt;class &#x27;str&#x27;&gt;&#x27;
    warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
================================ tests coverage ================================
_______________ coverage: platform linux, python 3.14.10-final-0 _______________

Coverage HTML written to dir htmlcov
Required test coverage of 98% reached. Total coverage: 98.94%
=========================== short test summary info ============================
FAILED scantpaper/tests/test_1111_save_pdf.py::test_save_pdf_with_hocr - AssertionError: imported page width correct
FAILED scantpaper/tests/test_211_tools.py::test_analyse_blank - IndexError: list index out of range
FAILED scantpaper/tests/test_211_tools.py::test_analyse_dark - IndexError: list index out of range
= 3 failed, 976 passed, 1 skipped, 5 xfailed, 834 warnings in 280.09s (0:04:40) =</pre>

---

mealie
<pre>/nix/store/8300vahrrhky5gal8kxgxgaqjc1rwwpv-python3-3.14.10/lib/python3.14/socket.py:961: PermissionError
=========================== short test summary info ============================
SKIPPED [1] tests/integration_tests/user_recipe_tests/test_recipe_bulk_import.py:8: Long Running Scraper
SKIPPED [1] tests/integration_tests/user_tests/test_user_login.py:263: requires ldap service in github actions
SKIPPED [1] tests/integration_tests/user_tests/test_user_login.py:284: requires ldap service in github actions
SKIPPED [1] tests/integration_tests/user_tests/test_user_login.py:292: requires ldap service in github actions
SKIPPED [1] tests/integration_tests/user_tests/test_user_login.py:313: requires ldap service in github actions
SKIPPED [1] tests/integration_tests/user_tests/test_user_login.py:321: requires ldap service in github actions
SKIPPED [1] tests/integration_tests/user_tests/test_user_login.py:347: requires ldap service in github actions
SKIPPED [1] tests/integration_tests/user_tests/test_user_login.py:374: requires ldap service in github actions
SKIPPED [1] tests/integration_tests/user_tests/test_user_login.py:400: requires ldap service in github actions
SKIPPED [1] tests/integration_tests/user_tests/test_user_login.py:426: requires ldap service in github actions
SKIPPED [6] tests/unit_tests/test_recipe_parser.py:18: Long Running API Test - manually run when updating the parser
FAILED tests/unit_tests/pkgs/safehttp/test_transport.py::test_async_transport_pins_connection_to_validated_ip - PermissionError: [Errno 1] Operation not permitted
FAILED tests/unit_tests/pkgs/safehttp/test_transport.py::test_async_transport_falls_back_to_a_reachable_address[ips0] - PermissionError: [Errno 1] Operation not permitted
FAILED tests/unit_tests/pkgs/safehttp/test_transport.py::test_async_transport_falls_back_to_a_reachable_address[ips1] - PermissionError: [Errno 1] Operation not permitted
FAILED tests/unit_tests/pkgs/safehttp/test_transport.py::test_sync_post_blocks_loopback_by_default - PermissionError: [Errno 1] Operation not permitted
FAILED tests/unit_tests/pkgs/safehttp/test_transport.py::test_sync_post_allows_configured_host - PermissionError: [Errno 1] Operation not permitted
FAILED tests/unit_tests/test_main.py::test_dualstack_socket_disables_ipv6_only_when_supported - PermissionError: [Errno 1] Operation not permitted (while attempting to bin...
6 failed, 3853 passed, 16 skipped in 122.98s (0:02:02)</pre>

python313Packages.fpdf2
<pre>    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/errors/test_FPDF_errors.py::test_encoding_exception - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/Fonts&#x27;
FAILED test/fonts/test_unicode_font_utils.py::test_init - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/Fonts&#x27;
FAILED test/fonts/test_unicode_font_utils.py::test_detect_script_in_text_cyrillic - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/Fonts&#x27;
FAILED test/fonts/test_unicode_font_utils.py::test_detect_script_in_text_arabic - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/Fonts&#x27;
FAILED test/fonts/test_unicode_font_utils.py::test_detect_script_in_text_latin_only - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/Fonts&#x27;
FAILED test/fonts/test_unicode_font_utils.py::test_get_recommended_fonts_for_script_cyrillic - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/Fonts&#x27;
FAILED test/fonts/test_unicode_font_utils.py::test_get_font_recommendation_for_text - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/Fonts&#x27;
FAILED test/fonts/test_unicode_font_utils.py::test_list_available_unicode_fonts - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/Fonts&#x27;
FAILED test/fonts/test_unicode_font_utils.py::test_get_unicode_font_recommendation - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/Fonts&#x27;
FAILED test/fonts/test_unicode_font_utils.py::test_suggest_unicode_font_for_error_cyrillic - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/Fonts&#x27;
FAILED test/fonts/test_unicode_font_utils.py::test_suggest_unicode_font_for_error_arabic - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/Fonts&#x27;
FAILED test/fonts/test_unicode_font_utils.py::test_suggest_unicode_font_for_error_no_script - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/Fonts&#x27;
FAILED test/fonts/test_unicode_font_utils.py::test_unicode_font_manager_with_real_fonts - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/Fonts&#x27;
FAILED test/fonts/test_unicode_font_utils.py::test_script_detection_accuracy - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/Fonts&#x27;
FAILED test/html/test_html.py::test_bulleted_paragraphs - PermissionError: [Errno 1] Operation not permitted: &#x27;/System/Library/Fonts&#x27;
= 15 failed, 2425 passed, 2 skipped, 4 deselected, 1 xfailed, 18 warnings in 43.02s =</pre>
