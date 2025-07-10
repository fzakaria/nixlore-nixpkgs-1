From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vtk: 9.2.6 -> 9.5.0
Date: Thu, 10 Jul 2025 23:47:03 +0000
Message-ID: <417613.c3059557872@nixpkgs.nixlore.dev>
In-Reply-To: <417613@nixpkgs.nixlore.dev>
References: <417613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417613#issuecomment-3059557872
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 417613`
Commit: `02a3da82e4bca1862bf22769f0286aa4c2b6abed`

---
### `aarch64-darwin`

  :x: 5 packages failed to build:

- python312Packages.pymatgen
- python312Packages.pymatgen.dist
- python312Packages.sumo
- python312Packages.sumo.dist
- therion

  :white_check_mark: 20 packages built:

- ants
- elmerfem
- f3d
- gdcm
- itk (itk_5)
- itk_5_2
- octavePackages.dicom
- pcl
- python312Packages.f3d
- python312Packages.gdcm
- python312Packages.vtk
- python313Packages.f3d
- python313Packages.gdcm
- python313Packages.mayavi
- python313Packages.mayavi.dist
- vtk-full (python313Packages.vtk)
- viskores
- vtk (vtk_9_5)
- vtkWithQt5
- vtkWithQt6

---

Error logs: `aarch64-darwin`

python312Packages.pymatgen
<pre>SKIPPED [1] tests/transformations/test_advanced_transformations.py:364: enum_lib not present.
SKIPPED [1] tests/transformations/test_advanced_transformations.py:492: enum_lib not present.
SKIPPED [1] tests/transformations/test_advanced_transformations.py:540: enum_lib not present.
SKIPPED [1] tests/transformations/test_advanced_transformations.py:549: enum_lib not present.
SKIPPED [1] tests/transformations/test_advanced_transformations.py:607: mcsqs not present.
SKIPPED [1] tests/transformations/test_advanced_transformations.py:617: mcsqs not present.
SKIPPED [1] tests/transformations/test_advanced_transformations.py:638: mcsqs not present.
SKIPPED [1] tests/transformations/test_advanced_transformations.py:656: icet not installed.
SKIPPED [1] tests/transformations/test_advanced_transformations.py:670: icet not installed.
SKIPPED [1] tests/transformations/test_advanced_transformations.py:681: icet not installed.
SKIPPED [1] tests/symmetry/test_kpaths.py:21: No seek path present.
SKIPPED [1] tests/transformations/test_site_transformations.py:213: enum_lib not present.
SKIPPED [1] tests/transformations/test_standard_transformations.py:280: enum_lib not present.
SKIPPED [1] tests/transformations/test_standard_transformations.py:239: enum_lib not present.
SKIPPED [1] tests/transformations/test_standard_transformations.py:256: enum_lib not present.
SKIPPED [1] tests/transformations/test_standard_transformations.py:274: enum_lib not present.
SKIPPED [1] tests/analysis/magnetism/test_analyzer.py:263: enumlib not present
SKIPPED [1] tests/analysis/magnetism/test_analyzer.py:299: enumlib not present
SKIPPED [1] tests/transformations/test_advanced_transformations.py:874: hiphive not present
1 failed, 2701 passed, 180 skipped, 416593 warnings in 190.98s (0:03:10)</pre>
