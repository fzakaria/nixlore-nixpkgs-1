From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ase: cleanup, skip failing test
Date: Mon, 30 Jun 2025 20:54:17 +0000
Message-ID: <421266.c3020678372@nixpkgs.nixlore.dev>
In-Reply-To: <421266@nixpkgs.nixlore.dev>
References: <421266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421266#issuecomment-3020678372
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 421266`
Commit: `752706cc274d22aa73d25b22736de602863fe7ae`

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- python312Packages.pymatgen
- python312Packages.pymatgen.dist
- python312Packages.simple-dftd3
- python312Packages.simple-dftd3.dist
- python312Packages.sumo
- python312Packages.sumo.dist
- python313Packages.simple-dftd3
- python313Packages.simple-dftd3.dist

  :white_check_mark: 28 packages built:

- molbar (python313Packages.molbar)
- molbar.dist (python313Packages.molbar.dist)
- python312Packages.ase
- python312Packages.ase.dist
- python312Packages.boltztrap2
- python312Packages.boltztrap2.dist
- python312Packages.dscribe
- python312Packages.dscribe.dist
- python312Packages.gpaw
- python312Packages.gpaw.dist
- python312Packages.molbar
- python312Packages.molbar.dist
- python312Packages.nglview
- python312Packages.nglview.dist
- python312Packages.qcengine
- python312Packages.qcengine.dist
- python313Packages.ase
- python313Packages.ase.dist
- python313Packages.boltztrap2
- python313Packages.boltztrap2.dist
- python313Packages.dscribe
- python313Packages.dscribe.dist
- python313Packages.gpaw
- python313Packages.gpaw.dist
- python313Packages.nglview
- python313Packages.nglview.dist
- python313Packages.qcengine
- python313Packages.qcengine.dist

---

Error logs: `x86_64-linux`

python312Packages.pymatgen
<pre>SKIPPED [1] tests/transformations/test_advanced_transformations.py:638: mcsqs not present.
SKIPPED [1] tests/transformations/test_advanced_transformations.py:670: icet not installed.
SKIPPED [1] tests/transformations/test_advanced_transformations.py:656: icet not installed.
SKIPPED [1] tests/transformations/test_advanced_transformations.py:681: icet not installed.
SKIPPED [1] tests/transformations/test_advanced_transformations.py:607: mcsqs not present.
SKIPPED [1] tests/transformations/test_advanced_transformations.py:874: hiphive not present
SKIPPED [1] tests/core/test_surface.py:700: This test relies on neighbor orders and is hard coded. Disable temporarily
SKIPPED [1] tests/transformations/test_site_transformations.py:214: enum_lib not present.
SKIPPED [1] tests/phonon/test_gruneisen.py:139: Phonopy not present
SKIPPED [1] tests/phonon/test_gruneisen.py:99: Phonopy not present
SKIPPED [1] tests/phonon/test_gruneisen.py:123: Phonopy not present
SKIPPED [1] tests/phonon/test_gruneisen.py:135: Phonopy not present
SKIPPED [1] tests/phonon/test_gruneisen.py:103: Phonopy not present
SKIPPED [1] tests/phonon/test_gruneisen.py:112: Phonopy not present
SKIPPED [1] tests/transformations/test_standard_transformations.py:254: enum_lib not present.
SKIPPED [1] tests/transformations/test_standard_transformations.py:272: enum_lib not present.
SKIPPED [1] tests/transformations/test_standard_transformations.py:278: enum_lib not present.
SKIPPED [1] tests/transformations/test_standard_transformations.py:237: enum_lib not present.
SKIPPED [1] tests/core/test_xcfunc.py:56: TODO:
5 failed, 2881 passed, 198 skipped, 450898 warnings in 263.76s (0:04:23)</pre>
