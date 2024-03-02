From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.spacy: 3.7.3 -> 3.7.4
Date: Sat, 02 Mar 2024 23:09:14 +0000
Message-ID: <289693.c1974935660@nixpkgs.nixlore.dev>
In-Reply-To: <289693@nixpkgs.nixlore.dev>
References: <289693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289693#issuecomment-1974935660
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh wait... I guess that it is a builder problem ^^
```
=========================== short test summary info ============================
FAILED tests/test_textnets.py::test_plot_layout - MemoryError: ("cairo returned CAIRO_STATUS_NO_MEMORY: b'out of memory'", 1)
FAILED tests/test_textnets.py::test_plot_projected - MemoryError: ("cairo returned CAIRO_STATUS_NO_MEMORY: b'out of memory'", 1)
FAILED tests/test_textnets.py::test_plot_backbone - MemoryError: ("cairo returned CAIRO_STATUS_NO_MEMORY: b'out of memory'", 1)
FAILED tests/test_textnets.py::test_plot_scaled - MemoryError: ("cairo returned CAIRO_STATUS_NO_MEMORY: b'out of memory'", 1)
FAILED tests/test_textnets.py::test_plot_filtered - MemoryError: ("cairo returned CAIRO_STATUS_NO_MEMORY: b'out of memory'", 1)
============ 5 failed, 25 passed, 1 deselected, 3 warnings in 4.94s ============
```
