From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] itk: fix contradictory ITK_USE_SYSTEM_EIGEN cmake flags
Date: Tue, 04 Feb 2025 23:10:38 +0000
Message-ID: <367173.c2635269077@nixpkgs.nixlore.dev>
In-Reply-To: <367173@nixpkgs.nixlore.dev>
References: <367173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367173#issuecomment-2635269077
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 367173`

---
### `x86_64-linux`

  :x: 7 packages failed to build:

- mirtk
- python312Packages.itk
- python312Packages.pydicom-seg
- python312Packages.pydicom-seg.dist
- python313Packages.itk
- python313Packages.pydicom-seg
- python313Packages.pydicom-seg.dist

  :white_check_mark: 40 packages built:

- ants
- c3d
- elastix
- ezminc
- intensity-normalization (python312Packages.intensity-normalization)
- intensity-normalization.dist (python312Packages.intensity-normalization.dist)
- itk
- itk_5_2
- mrtrix
- python312Packages.medpy
- python312Packages.medpy.dist
- python312Packages.medvol
- python312Packages.medvol.dist
- python312Packages.napari-nifti
- python312Packages.napari-nifti.dist
- python312Packages.pymedio
- python312Packages.pymedio.dist
- python312Packages.pyradiomics
- python312Packages.pyradiomics.dist
- python312Packages.simpleitk
- python312Packages.simpleitk.dist
- python312Packages.torchio
- python312Packages.torchio.dist
- python313Packages.intensity-normalization
- python313Packages.intensity-normalization.dist
- python313Packages.medpy
- python313Packages.medpy.dist
- python313Packages.medvol
- python313Packages.medvol.dist
- python313Packages.napari-nifti
- python313Packages.napari-nifti.dist
- python313Packages.pymedio
- python313Packages.pymedio.dist
- python313Packages.pyradiomics
- python313Packages.pyradiomics.dist
- python313Packages.simpleitk
- python313Packages.simpleitk.dist
- python313Packages.torchio
- python313Packages.torchio.dist
- simpleitk
