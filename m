From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] vtk: 9.2.6 -> 9.4.2
Date: Fri, 02 May 2025 16:41:51 +0000
Message-ID: <385080.c2847658855@nixpkgs.nixlore.dev>
In-Reply-To: <385080@nixpkgs.nixlore.dev>
References: <385080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385080#issuecomment-2847658855
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 385080`

---
### `aarch64-darwin`

  :fast_forward: 5 packages marked as broken and skipped:

- c3d
- python312Packages.mayavi
- python312Packages.mayavi.dist
- python313Packages.pyvista
- python313Packages.pyvista.dist

  :x: 25 packages failed to build:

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
- python312Packages.pymatgen
- python312Packages.pymatgen.dist
- python312Packages.pyvista
- python312Packages.pyvista.dist
- python312Packages.sfepy
- python312Packages.sfepy.dist
- python312Packages.sumo
- python312Packages.sumo.dist
- python312Packages.vtk
- python313Packages.f3d
- python313Packages.gdcm
- python313Packages.vtk
- therion
- vtk (vtk_9)
- vtkWithQt5 (vtk_9_withQt5)

  :white_check_mark: 1 package built:

- vtk_9_2
```
vtk-qvtk-aarch64-darwin> /tmp/nix-build-vtk-qvtk-9.4.2.drv-0/VTK-9.4.2/ThirdParty/libxml2/vtklibxml2/dict.c:970:17: error: call to undeclared function 'getentropy'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
vtk-qvtk-aarch64-darwin>   970 |             if (getentropy(globalRngState, sizeof(globalRngState)) == 0)
vtk-qvtk-aarch64-darwin>       |                 ^
```
