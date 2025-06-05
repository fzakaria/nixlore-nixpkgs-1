From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gdcm: 3.0.24 -> 3.0.25
Date: Thu, 05 Jun 2025 13:58:56 +0000
Message-ID: <410841.c2944533296@nixpkgs.nixlore.dev>
In-Reply-To: <410841@nixpkgs.nixlore.dev>
References: <410841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410841#issuecomment-2944533296
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 410841`
Commit: `6cffba31f094136e82d6923a50eb846134ec7562`

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- otb
- python312Packages.pyotb
- python312Packages.pyotb.dist
- python313Packages.pyotb
- python313Packages.pyotb.dist

  :white_check_mark: 143 packages built:

- ants
- c3d
- elastix
- expliot
- expliot.dist
- ezminc
- gdcm
- intensity-normalization (python312Packages.intensity-normalization)
- intensity-normalization.dist (python312Packages.intensity-normalization.dist)
- itk (itk_5)
- itk_5_2
- mirtk
- mrtrix
- octavePackages.dicom
- python312Packages.dcmstack
- python312Packages.dcmstack.dist
- python312Packages.deid
- python312Packages.deid.dist
- python312Packages.dicom-numpy
- python312Packages.dicom-numpy.dist
- python312Packages.dicom2nifti
- python312Packages.dicom2nifti.dist
- python312Packages.dicomweb-client
- python312Packages.dicomweb-client.dist
- python312Packages.dipy
- python312Packages.dipy.dist
- python312Packages.fslpy
- python312Packages.fslpy.dist
- python312Packages.gdcm
- python312Packages.heudiconv
- python312Packages.heudiconv.dist
- python312Packages.highdicom
- python312Packages.highdicom.dist
- python312Packages.itk
- python312Packages.medpy
- python312Packages.medpy.dist
- python312Packages.medvol
- python312Packages.medvol.dist
- python312Packages.napari-nifti
- python312Packages.napari-nifti.dist
- python312Packages.nibabel
- python312Packages.nibabel.dist
- python312Packages.nilearn
- python312Packages.nilearn.dist
- python312Packages.nipy
- python312Packages.nipy.dist
- python312Packages.nipype
- python312Packages.nipype.dist
- python312Packages.nitime
- python312Packages.nitime.dist
- python312Packages.nitransforms
- python312Packages.nitransforms.dist
- python312Packages.niworkflows
- python312Packages.niworkflows.dist
- python312Packages.pybids
- python312Packages.pybids.dist
- python312Packages.pydicom
- python312Packages.pydicom.dist
- python312Packages.pylibjpeg
- python312Packages.pylibjpeg-openjpeg
- python312Packages.pylibjpeg-openjpeg.dist
- python312Packages.pylibjpeg.dist
- python312Packages.pymedio
- python312Packages.pymedio.dist
- python312Packages.pynetdicom
- python312Packages.pynetdicom.dist
- python312Packages.pyorthanc
- python312Packages.pyorthanc.dist
- python312Packages.pyradiomics
- python312Packages.pyradiomics.dist
- python312Packages.simpleitk
- python312Packages.simpleitk.dist
- python312Packages.templateflow
- python312Packages.templateflow.dist
- python312Packages.torchio
- python312Packages.torchio.dist
- python312Packages.trx-python
- python312Packages.trx-python.dist
- python312Packages.xnatpy
- python312Packages.xnatpy.dist
- python313Packages.dcmstack
- python313Packages.dcmstack.dist
- python313Packages.deid
- python313Packages.deid.dist
- python313Packages.dicom-numpy
- python313Packages.dicom-numpy.dist
- python313Packages.dicom2nifti
- python313Packages.dicom2nifti.dist
- python313Packages.dicomweb-client
- python313Packages.dicomweb-client.dist
- python313Packages.dipy
- python313Packages.dipy.dist
- python313Packages.fslpy
- python313Packages.fslpy.dist
- python313Packages.gdcm
- python313Packages.highdicom
- python313Packages.highdicom.dist
- python313Packages.intensity-normalization
- python313Packages.intensity-normalization.dist
- python313Packages.itk
- python313Packages.medpy
- python313Packages.medpy.dist
- python313Packages.medvol
- python313Packages.medvol.dist
- python313Packages.napari-nifti
- python313Packages.napari-nifti.dist
- python313Packages.nibabel
- python313Packages.nibabel.dist
- python313Packages.nilearn
- python313Packages.nilearn.dist
- python313Packages.nipy
- python313Packages.nipy.dist
- python313Packages.nitime
- python313Packages.nitime.dist
- python313Packages.nitransforms
- python313Packages.nitransforms.dist
- python313Packages.pybids
- python313Packages.pybids.dist
- python313Packages.pydicom
- python313Packages.pydicom.dist
- python313Packages.pylibjpeg
- python313Packages.pylibjpeg-openjpeg
- python313Packages.pylibjpeg-openjpeg.dist
- python313Packages.pylibjpeg.dist
- python313Packages.pymedio
- python313Packages.pymedio.dist
- python313Packages.pynetdicom
- python313Packages.pynetdicom.dist
- python313Packages.pyorthanc
- python313Packages.pyorthanc.dist
- python313Packages.pyradiomics
- python313Packages.pyradiomics.dist
- python313Packages.simpleitk
- python313Packages.simpleitk.dist
- python313Packages.templateflow
- python313Packages.templateflow.dist
- python313Packages.torchio
- python313Packages.torchio.dist
- python313Packages.trx-python
- python313Packages.trx-python.dist
- python313Packages.xnatpy
- python313Packages.xnatpy.dist
- simpleitk

---

Error logs: `x86_64-linux`

otb
<pre>[ 34%] Linking CXX executable ../../../bin/OTBDEMHeaderTest1
[ 34%] Built target OTBSARCalibrationHeaderTest1
[ 34%] Built target OTBImageManipulationHeaderTest2
[ 34%] Built target OTBLabelMapHeaderTest1
[ 34%] Linking CXX executable ../../../bin/OTBDempsterShaferHeaderTest1
[ 34%] Built target OTBDEMHeaderTest1
[ 34%] Linking CXX executable ../../../bin/OTBConversionHeaderTest1
[ 34%] Linking CXX executable ../../../../bin/OTBCornerHeaderTest1
[ 34%] Linking CXX shared library ../../../../lib/libOTBOpticalCalibration.so
[ 34%] Built target OTBDempsterShaferHeaderTest1
[ 34%] Built target OTBOpticalCalibration
[ 34%] Built target OTBConversionHeaderTest1
[ 34%] Linking CXX executable ../../../bin/OTBVectorDataManipulationHeaderTest1
[ 34%] Built target OTBCornerHeaderTest1
[ 34%] Built target OTBVectorDataManipulationHeaderTest1
[ 34%] Linking CXX shared library ../../../../lib/libOTBProjection.so
[ 34%] Built target OTBProjection
[ 35%] Linking CXX shared library ../../../../../lib/libOTBImageIO.so
[ 35%] Built target OTBImageIO
make: *** [Makefile:166: all] Error 2</pre>
