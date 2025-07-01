From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ase: fix broken build in sandbox
Date: Tue, 01 Jul 2025 00:51:51 +0000
Message-ID: <421290.c3021307403@nixpkgs.nixlore.dev>
In-Reply-To: <421290@nixpkgs.nixlore.dev>
References: <421290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421290#issuecomment-3021307403
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 421290`
Commit: `86b0b391d6e08bc6d06d11641a60b5aa917b546b`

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
<pre>SKIPPED [1] tests/transformations/test_advanced_transformations.py:607: mcsqs not present.
SKIPPED [1] tests/transformations/test_advanced_transformations.py:617: mcsqs not present.
SKIPPED [1] tests/transformations/test_advanced_transformations.py:638: mcsqs not present.
SKIPPED [1] tests/transformations/test_advanced_transformations.py:670: icet not installed.
SKIPPED [1] tests/transformations/test_advanced_transformations.py:656: icet not installed.
SKIPPED [1] tests/transformations/test_advanced_transformations.py:97: enum_lib not present.
SKIPPED [1] tests/transformations/test_advanced_transformations.py:681: icet not installed.
SKIPPED [1] tests/transformations/test_advanced_transformations.py:874: hiphive not present
SKIPPED [1] tests/transformations/test_site_transformations.py:214: enum_lib not present.
SKIPPED [1] tests/transformations/test_standard_transformations.py:254: enum_lib not present.
SKIPPED [1] tests/transformations/test_standard_transformations.py:272: enum_lib not present.
SKIPPED [1] tests/transformations/test_standard_transformations.py:278: enum_lib not present.
SKIPPED [1] tests/symmetry/test_kpaths.py:21: No seek path present.
SKIPPED [1] tests/transformations/test_standard_transformations.py:237: enum_lib not present.
SKIPPED [1] tests/io/qchem/test_outputs.py:350: OpenBabel not installed.
SKIPPED [1] tests/transformations/test_advanced_transformations.py:158: enum_lib not present.
SKIPPED [1] tests/transformations/test_advanced_transformations.py:188: enum_lib not present.
SKIPPED [3] tests/analysis/test_bond_dissociation.py:17: could not import 'openbabel': No module named 'openbabel'
SKIPPED [1] tests/core/test_surface.py:700: This test relies on neighbor orders and is hard coded. Disable temporarily
5 failed, 2881 passed, 198 skipped, 450859 warnings in 140.10s (0:02:20)</pre>
