From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vtk: fix build with clang 16
Date: Sun, 05 Nov 2023 22:00:44 +0000
Message-ID: <265665.c1793858642@nixpkgs.nixlore.dev>
In-Reply-To: <265665@nixpkgs.nixlore.dev>
References: <265665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265665#issuecomment-1793858642
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 265665` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  25 packages marked as broken and skipped:

- c3d
- elmerfem
- ezminc
- intensity-normalization
- intensity-normalization.dist
- python310Packages.intensity-normalization
- python310Packages.intensity-normalization.dist
- python310Packages.pydicom-seg
- python310Packages.pydicom-seg.dist
- python310Packages.pymedio
- python310Packages.pymedio.dist
- python310Packages.pyradiomics
- python310Packages.pyradiomics.dist
- python310Packages.torchio
- python310Packages.torchio.dist
- python311Packages.intensity-normalization
- python311Packages.intensity-normalization.dist
- python311Packages.pydicom-seg
- python311Packages.pydicom-seg.dist
- python311Packages.pymedio
- python311Packages.pymedio.dist
- python311Packages.pyradiomics
- python311Packages.pyradiomics.dist
- python311Packages.torchio
- python311Packages.torchio.dist

  17 packages failed to build:

- pcl
- python310Packages.dicom2nifti
- python310Packages.dicom2nifti.dist
- python310Packages.gdcm
- python310Packages.pyvista
- python310Packages.pyvista.dist
- python310Packages.sfepy
- python310Packages.sfepy.dist
- python311Packages.dicom2nifti
- python311Packages.dicom2nifti.dist
- python311Packages.gdcm
- python311Packages.mayavi
- python311Packages.mayavi.dist
- python311Packages.pyvista
- python311Packages.pyvista.dist
- python311Packages.sfepy
- python311Packages.sfepy.dist

  9 packages built:

- ants
- f3d
- gdcm
- python310Packages.mayavi
- python310Packages.mayavi.dist
- python310Packages.vtk
- python311Packages.vtk
- vtk (vtk_9)
- vtkWithQt5 (vtk_9_withQt5)
