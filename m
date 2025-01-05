From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vtk: fix darwin build
Date: Sun, 05 Jan 2025 00:24:54 +0000
Message-ID: <370945.c2571450992@nixpkgs.nixlore.dev>
In-Reply-To: <370945@nixpkgs.nixlore.dev>
References: <370945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370945#issuecomment-2571450992
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 370945`

---
### `aarch64-darwin`

  :fast_forward: 5 packages marked as broken and skipped:

- c3d
- python312Packages.pylibjpeg-openjpeg
- python312Packages.pylibjpeg-openjpeg.dist
- python313Packages.pylibjpeg-openjpeg
- python313Packages.pylibjpeg-openjpeg.dist

  :x: 41 packages failed to build:

- elmerfem
- pcl
- python312Packages.deid
- python312Packages.deid.dist
- python312Packages.dicom2nifti
- python312Packages.dicom2nifti.dist
- python312Packages.dicomweb-client
- python312Packages.dicomweb-client.dist
- python312Packages.fslpy
- python312Packages.fslpy.dist
- python312Packages.heudiconv
- python312Packages.heudiconv.dist
- python312Packages.highdicom
- python312Packages.highdicom.dist
- python312Packages.mayavi
- python312Packages.mayavi.dist
- python312Packages.nipy
- python312Packages.nipy.dist
- python312Packages.niworkflows
- python312Packages.niworkflows.dist
- python312Packages.pyorthanc
- python312Packages.pyorthanc.dist
- python312Packages.sfepy
- python312Packages.sfepy.dist
- python313Packages.deid
- python313Packages.deid.dist
- python313Packages.dicom2nifti
- python313Packages.dicom2nifti.dist
- python313Packages.dicomweb-client
- python313Packages.dicomweb-client.dist
- python313Packages.fslpy
- python313Packages.fslpy.dist
- python313Packages.highdicom
- python313Packages.highdicom.dist
- python313Packages.nipy
- python313Packages.nipy.dist
- python313Packages.pyorthanc
- python313Packages.pyorthanc.dist
- python313Packages.pyvista
- python313Packages.pyvista.dist
- therion

  :white_check_mark: 74 packages built:

- ants
- f3d
- gdcm
- itk (itk_5)
- itk_5_2
- octavePackages.dicom
- python312Packages.dcmstack
- python312Packages.dcmstack.dist
- python312Packages.dicom-numpy
- python312Packages.dicom-numpy.dist
- python312Packages.dipy
- python312Packages.dipy.dist
- python312Packages.f3d
- python312Packages.gdcm
- python312Packages.nibabel
- python312Packages.nibabel.dist
- python312Packages.nilearn
- python312Packages.nilearn.dist
- python312Packages.nipype
- python312Packages.nipype.dist
- python312Packages.nitime
- python312Packages.nitime.dist
- python312Packages.nitransforms
- python312Packages.nitransforms.dist
- python312Packages.pybids
- python312Packages.pybids.dist
- python312Packages.pydicom
- python312Packages.pydicom.dist
- python312Packages.pylibjpeg
- python312Packages.pylibjpeg.dist
- python312Packages.pynetdicom
- python312Packages.pynetdicom.dist
- python312Packages.pyvista
- python312Packages.pyvista.dist
- python312Packages.templateflow
- python312Packages.templateflow.dist
- python312Packages.trx-python
- python312Packages.trx-python.dist
- python312Packages.vtk
- python312Packages.xnatpy
- python312Packages.xnatpy.dist
- python313Packages.dcmstack
- python313Packages.dcmstack.dist
- python313Packages.dicom-numpy
- python313Packages.dicom-numpy.dist
- python313Packages.dipy
- python313Packages.dipy.dist
- python313Packages.f3d
- python313Packages.gdcm
- python313Packages.nibabel
- python313Packages.nibabel.dist
- python313Packages.nilearn
- python313Packages.nilearn.dist
- python313Packages.nitime
- python313Packages.nitime.dist
- python313Packages.nitransforms
- python313Packages.nitransforms.dist
- python313Packages.pybids
- python313Packages.pybids.dist
- python313Packages.pydicom
- python313Packages.pydicom.dist
- python313Packages.pylibjpeg
- python313Packages.pylibjpeg.dist
- python313Packages.pynetdicom
- python313Packages.pynetdicom.dist
- python313Packages.templateflow
- python313Packages.templateflow.dist
- python313Packages.trx-python
- python313Packages.trx-python.dist
- python313Packages.vtk
- python313Packages.xnatpy
- python313Packages.xnatpy.dist
- vtk (vtk_9)
- vtkWithQt5 (vtk_9_withQt5)
