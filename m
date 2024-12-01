From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] gdcm: switch to new sdk pattern on darwin and fixes build
Date: Sun, 01 Dec 2024 18:44:49 +0000
Message-ID: <359669.c2510203796@nixpkgs.nixlore.dev>
In-Reply-To: <359669@nixpkgs.nixlore.dev>
References: <359669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359669#issuecomment-2510203796
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 359669` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  27 packages marked as broken and skipped:

- c3d
- intensity-normalization
- intensity-normalization.dist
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

  11 packages failed to build:

- ants
- gdcm
- itk (itk_5)
- itk_5_2
- octavePackages.dicom
- python311Packages.dicom2nifti
- python311Packages.dicom2nifti.dist
- python311Packages.gdcm
- python312Packages.dicom2nifti
- python312Packages.dicom2nifti.dist
- python312Packages.gdcm
