From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] vtk: switch to new sdk pattern on darwin
Date: Wed, 04 Dec 2024 21:41:57 +0000
Message-ID: <359457.c2518618866@nixpkgs.nixlore.dev>
In-Reply-To: <359457@nixpkgs.nixlore.dev>
References: <359457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359457#issuecomment-2518618866
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 359457` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  30 packages marked as broken and skipped:

- c3d
- f3d_egl
- intensity-normalization
- intensity-normalization.dist
- python311Packages.f3d_egl
- python311Packages.intensity-normalization
- python311Packages.intensity-normalization.dist
- python311Packages.medpy
- python311Packages.medpy.dist
- python311Packages.pydicom-seg
- python311Packages.pydicom-seg.dist
- python311Packages.pymedio
- python311Packages.pymedio.dist
- python311Packages.pyradiomics
- python311Packages.pyradiomics.dist
- python311Packages.torchio
- python311Packages.torchio.dist
- python312Packages.f3d_egl
- python312Packages.intensity-normalization
- python312Packages.intensity-normalization.dist
- python312Packages.medpy
- python312Packages.medpy.dist
- python312Packages.pydicom-seg
- python312Packages.pydicom-seg.dist
- python312Packages.pymedio
- python312Packages.pymedio.dist
- python312Packages.pyradiomics
- python312Packages.pyradiomics.dist
- python312Packages.torchio
- python312Packages.torchio.dist

  9 packages failed to build:

- elmerfem
- f3d
- python311Packages.f3d
- python311Packages.sfepy
- python311Packages.sfepy.dist
- python312Packages.f3d
- python312Packages.sfepy
- python312Packages.sfepy.dist
- therion

  24 packages built:

- ants
- gdcm
- itk (itk_5)
- itk_5_2
- octavePackages.dicom
- pcl
- python311Packages.dicom2nifti
- python311Packages.dicom2nifti.dist
- python311Packages.gdcm
- python311Packages.mayavi
- python311Packages.mayavi.dist
- python311Packages.pyvista
- python311Packages.pyvista.dist
- python311Packages.vtk
- python312Packages.dicom2nifti
- python312Packages.dicom2nifti.dist
- python312Packages.gdcm
- python312Packages.mayavi
- python312Packages.mayavi.dist
- python312Packages.pyvista
- python312Packages.pyvista.dist
- python312Packages.vtk
- vtk (vtk_9)
- vtkWithQt5 (vtk_9_withQt5)
