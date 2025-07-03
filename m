From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs/by-name/{a,b,c,d}*: migrate to format = "pyproject"
Date: Thu, 03 Jul 2025 12:27:07 +0000
Message-ID: <421927.c3032081171@nixpkgs.nixlore.dev>
In-Reply-To: <421927@nixpkgs.nixlore.dev>
References: <421927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421927#issuecomment-3032081171
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 421927`
Commit: `11f150163fc7c268b29b61b5a909fa530e4a12e2`

---
### `x86_64-darwin`

  :x: 9 packages failed to build:

- cantoolz
- cantoolz.dist
- clickable
- clickable.dist
- diffoscope
- diffoscope.dist
- diffoscope.man
- dnsviz
- dnsviz.dist

  :white_check_mark: 78 packages built:

- accelergy
- accelergy.dist
- adafruit-ampy
- adafruit-ampy.dist
- addic7ed-cli
- addic7ed-cli.dist
- aiodnsbrute
- aiodnsbrute.dist
- almonds
- almonds.dist
- amoco
- amoco.dist
- apksigcopier
- apksigcopier.dist
- apt-offline
- apt-offline.dist
- apt-offline.man
- archivy
- archivy.dist
- arsenal
- arsenal.dist
- arxiv-latex-cleaner
- arxiv-latex-cleaner.dist
- asn1editor
- asn1editor.dist
- base16-shell-preview
- base16-shell-preview.dist
- bashplotlib
- bashplotlib.dist
- bkyml
- bkyml.dist
- brotab
- brotab.dist
- btlejack
- btlejack.dist
- bumpver
- bumpver.dist
- charge-lnd
- charge-lnd.dist
- chatblade
- chatblade.dist
- colorz
- colorz.dist
- compdb
- compdb.dist
- cp210x-program
- cp210x-program.dist
- creds
- creds.dist
- crlfsuite
- crlfsuite.dist
- csv2odf
- csv2odf.dist
- csvs-to-sqlite
- csvs-to-sqlite.dist
- cum
- cum.dist
- curseradio
- curseradio.dist
- cursewords
- cursewords.dist
- cvehound
- cvehound.dist
- dict-cc-py
- dict-cc-py.dist
- dnd-tools
- dnd-tools.dist
- dotfiles
- dotfiles.dist
- dpt-rp1-py
- dpt-rp1-py.dist
- dtrx
- dtrx.dist
- python312Packages.sphinx-markdown-builder
- python312Packages.sphinx-markdown-builder.dist
- python313Packages.sphinx-markdown-builder
- python313Packages.sphinx-markdown-builder.dist
- timeloop

---
### `aarch64-darwin`

  :x: 5 packages failed to build:

- diffoscope
- diffoscope.dist
- diffoscope.man
- dnsviz
- dnsviz.dist

  :white_check_mark: 82 packages built:

- accelergy
- accelergy.dist
- adafruit-ampy
- adafruit-ampy.dist
- addic7ed-cli
- addic7ed-cli.dist
- aiodnsbrute
- aiodnsbrute.dist
- almonds
- almonds.dist
- amoco
- amoco.dist
- apksigcopier
- apksigcopier.dist
- apt-offline
- apt-offline.dist
- apt-offline.man
- archivy
- archivy.dist
- arsenal
- arsenal.dist
- arxiv-latex-cleaner
- arxiv-latex-cleaner.dist
- asn1editor
- asn1editor.dist
- base16-shell-preview
- base16-shell-preview.dist
- bashplotlib
- bashplotlib.dist
- bkyml
- bkyml.dist
- brotab
- brotab.dist
- btlejack
- btlejack.dist
- bumpver
- bumpver.dist
- cantoolz
- cantoolz.dist
- charge-lnd
- charge-lnd.dist
- chatblade
- chatblade.dist
- clickable
- clickable.dist
- colorz
- colorz.dist
- compdb
- compdb.dist
- cp210x-program
- cp210x-program.dist
- creds
- creds.dist
- crlfsuite
- crlfsuite.dist
- csv2odf
- csv2odf.dist
- csvs-to-sqlite
- csvs-to-sqlite.dist
- cum
- cum.dist
- curseradio
- curseradio.dist
- cursewords
- cursewords.dist
- cvehound
- cvehound.dist
- dict-cc-py
- dict-cc-py.dist
- dnd-tools
- dnd-tools.dist
- dotfiles
- dotfiles.dist
- dpt-rp1-py
- dpt-rp1-py.dist
- dtrx
- dtrx.dist
- python312Packages.sphinx-markdown-builder
- python312Packages.sphinx-markdown-builder.dist
- python313Packages.sphinx-markdown-builder
- python313Packages.sphinx-markdown-builder.dist
- timeloop

---

Error logs: `x86_64-darwin`

cantoolz
<pre>=============================== warnings summary ===============================
cantoolz/engine.py:27
  /nix/var/nix/builds/nix-build-cantoolz-3.7.0.drv-0/source/cantoolz/engine.py:27: SyntaxWarning: invalid escape sequence '\ '
    / ____|   /\   | \ | |__   __|        | |

tests/modules/test_analyze.py: 16 warnings
tests/modules/test_can_control.py: 5 warnings
tests/modules/test_firewall.py: 12 warnings
tests/modules/test_fuzz.py: 6 warnings
tests/modules/test_hw_usbtin.py: 3 warnings
tests/modules/test_ping.py: 18 warnings
tests/modules/test_replay.py: 20 warnings
tests/modules/test_simple_io.py: 4 warnings
  <frozen importlib._bootstrap>:530: DeprecationWarning: the load_module() method is deprecated and slated for removal in Python 3.15; use exec_module() instead

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/modules/test_replay.py::TestReplay::test_replay - AssertionError: False is not true : Should be 3 groups found
FAILED tests/modules/test_replay.py::TestReplay::test_replay2 - AssertionError: False is not true : Should be 2 packets sent
===== 2 failed, 24 passed, 2 deselected, 85 warnings in 165.61s (0:02:45) ======</pre>

clickable
<pre>DEBUG    clickable:project.py:243 App config value install_dir: /nix/var/nix/builds/nix-build-clickable-8.3.1.drv-0/source/build/x86_64-linux-gnu/app/install
DEBUG    clickable:project.py:243 App config value image_setup: {}
DEBUG    clickable:project.py:243 App config value qt_version: 5.12
DEBUG    clickable:project.py:243 App config value rust_channel: None
DEBUG    clickable:project.py:243 App config value framework: ubuntu-sdk-20.04.1
DEBUG    clickable:project.py:243 App config value always_clean: False
DEBUG    clickable:project.py:243 App config value skip_review: False
DEBUG    clickable:project.py:243 App config value ignore_review_warnings: None
DEBUG    clickable:project.py:243 App config value ignore_review_errors: None
WARNING  clickable:project.py:779 This project does not have a required Clickable version configured ("clickable_minimum_required"). See https://clickable-ut.dev/en/dev/migration.html for details about migration to Clickable 8 if you run into issues.
=========================== short test summary info ============================
FAILED tests/unit/test_ide_qtcreator.py::TestIdeQtCreatorCommand::test_command_overrided - PermissionError: [Errno 13] Permission denied: '/tmp/tests/qmlproject'
FAILED tests/unit/test_ide_qtcreator.py::TestIdeQtCreatorCommand::test_init_cmake_project - PermissionError: [Errno 13] Permission denied: '/tmp/tests/qmlproject'
FAILED tests/unit/test_ide_qtcreator.py::TestIdeQtCreatorCommand::test_init_cmake_project_exe_as_var - PermissionError: [Errno 13] Permission denied: '/tmp/tests/qmlproject'
FAILED tests/unit/test_ide_qtcreator.py::TestIdeQtCreatorCommand::test_init_cmake_project_no_exe - PermissionError: [Errno 13] Permission denied: '/tmp/tests/qmlproject'
FAILED tests/unit/test_ide_qtcreator.py::TestIdeQtCreatorCommand::test_init_cmake_project_no_to_prompt - PermissionError: [Errno 13] Permission denied: '/tmp/tests/qmlproject'
FAILED tests/unit/test_ide_qtcreator.py::TestIdeQtCreatorCommand::test_initialize_qtcreator_conf - PermissionError: [Errno 13] Permission denied: '/tmp/tests/qmlproject'
FAILED tests/unit/test_ide_qtcreator.py::TestIdeQtCreatorCommand::test_project_pre_configured - PermissionError: [Errno 13] Permission denied: '/tmp/tests/qmlproject'
FAILED tests/unit/test_ide_qtcreator.py::TestIdeQtCreatorCommand::test_recurse_replace - PermissionError: [Errno 13] Permission denied: '/tmp/tests/qmlproject'
================= 8 failed, 15 passed, 37 deselected in 5.79s ==================</pre>
