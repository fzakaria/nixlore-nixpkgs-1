From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdcm: 3.0.23 -> 3.0.24
Date: Tue, 07 May 2024 16:33:37 +0000
Message-ID: <308953.c2098864234@nixpkgs.nixlore.dev>
In-Reply-To: <308953@nixpkgs.nixlore.dev>
References: <308953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308953#issuecomment-2098864234
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Results of nixpkgs-review on x86_64-linux:

```
Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/308953

1 package marked as broken and skipped:
ezminc

4 packages failed to build:
python311Packages.pydicom-seg python311Packages.pydicom-seg.dist python312Packages.pydicom-seg python312Packages.pydicom-seg.dist

38 packages built:
ants c3d elastix gdcm intensity-normalization intensity-normalization.dist itk itk_5_2 mirtk mrtrix octavePackages.dicom python311Packages.dicom2nifti python311Packages.dicom2nifti.dist python311Packages.gdcm python311Packages.medpy python311Packages.medpy.dist python311Packages.pymedio python311Packages.pymedio.dist python311Packages.pyradiomics python311Packages.pyradiomics.dist python311Packages.simpleitk python311Packages.simpleitk.dist python311Packages.torchio python311Packages.torchio.dist python312Packages.dicom2nifti python312Packages.dicom2nifti.dist python312Packages.gdcm python312Packages.medpy python312Packages.medpy.dist python312Packages.pymedio python312Packages.pymedio.dist python312Packages.pyradiomics python312Packages.pyradiomics.dist python312Packages.simpleitk python312Packages.simpleitk.dist python312Packages.torchio python312Packages.torchio.dist simpleitk
```

Everything looks good (pydicom-seg is already broken on master).
