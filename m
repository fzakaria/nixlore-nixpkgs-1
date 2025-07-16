From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdcm: 3.0.25 -> 3.0.26
Date: Wed, 16 Jul 2025 21:25:22 +0000
Message-ID: <422597.c3080956700@nixpkgs.nixlore.dev>
In-Reply-To: <422597@nixpkgs.nixlore.dev>
References: <422597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422597#issuecomment-3080956700
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 422597`
Commit: `b43b36e1fcbb2ace67788c9605ebbc8905d8fba3`

---
### `x86_64-linux`

  :x: 66 packages failed to build:

- intensity-normalization (python313Packages.intensity-normalization)
- intensity-normalization.dist (python313Packages.intensity-normalization.dist)
- python312Packages.dcmstack
- python312Packages.dcmstack.dist
- python312Packages.dicom2nifti
- python312Packages.dicom2nifti.dist
- python312Packages.dipy
- python312Packages.dipy.dist
- python312Packages.fslpy
- python312Packages.fslpy.dist
- python312Packages.heudiconv
- python312Packages.heudiconv.dist
- python312Packages.intensity-normalization
- python312Packages.intensity-normalization.dist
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
- python312Packages.pymedio
- python312Packages.pymedio.dist
- python312Packages.templateflow
- python312Packages.templateflow.dist
- python312Packages.torchio
- python312Packages.torchio.dist
- python312Packages.trx-python
- python312Packages.trx-python.dist
- python313Packages.dcmstack
- python313Packages.dcmstack.dist
- python313Packages.dicom2nifti
- python313Packages.dicom2nifti.dist
- python313Packages.dipy
- python313Packages.dipy.dist
- python313Packages.fslpy
- python313Packages.fslpy.dist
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
- python313Packages.pymedio
- python313Packages.pymedio.dist
- python313Packages.templateflow
- python313Packages.templateflow.dist
- python313Packages.torchio
- python313Packages.torchio.dist
- python313Packages.trx-python
- python313Packages.trx-python.dist

  :white_check_mark: 82 packages built:

- ants
- c3d
- elastix
- expliot
- expliot.dist
- ezminc
- gdcm
- itk (itk_5)
- itk_5_2
- mirtk
- mrtrix
- octavePackages.dicom
- otb
- python312Packages.deid
- python312Packages.deid.dist
- python312Packages.dicom-numpy
- python312Packages.dicom-numpy.dist
- python312Packages.dicomweb-client
- python312Packages.dicomweb-client.dist
- python312Packages.gdcm
- python312Packages.highdicom
- python312Packages.highdicom.dist
- python312Packages.itk
- python312Packages.medpy
- python312Packages.medpy.dist
- python312Packages.medvol
- python312Packages.medvol.dist
- python312Packages.napari-nifti
- python312Packages.napari-nifti.dist
- python312Packages.pydicom
- python312Packages.pydicom.dist
- python312Packages.pylibjpeg
- python312Packages.pylibjpeg-openjpeg
- python312Packages.pylibjpeg-openjpeg.dist
- python312Packages.pylibjpeg.dist
- python312Packages.pynetdicom
- python312Packages.pynetdicom.dist
- python312Packages.pyorthanc
- python312Packages.pyorthanc.dist
- python312Packages.pyotb
- python312Packages.pyotb.dist
- python312Packages.pyradiomics
- python312Packages.pyradiomics.dist
- python312Packages.simpleitk
- python312Packages.simpleitk.dist
- python312Packages.xnatpy
- python312Packages.xnatpy.dist
- python313Packages.deid
- python313Packages.deid.dist
- python313Packages.dicom-numpy
- python313Packages.dicom-numpy.dist
- python313Packages.dicomweb-client
- python313Packages.dicomweb-client.dist
- python313Packages.gdcm
- python313Packages.highdicom
- python313Packages.highdicom.dist
- python313Packages.itk
- python313Packages.medpy
- python313Packages.medpy.dist
- python313Packages.medvol
- python313Packages.medvol.dist
- python313Packages.napari-nifti
- python313Packages.napari-nifti.dist
- python313Packages.pydicom
- python313Packages.pydicom.dist
- python313Packages.pylibjpeg
- python313Packages.pylibjpeg-openjpeg
- python313Packages.pylibjpeg-openjpeg.dist
- python313Packages.pylibjpeg.dist
- python313Packages.pynetdicom
- python313Packages.pynetdicom.dist
- python313Packages.pyorthanc
- python313Packages.pyorthanc.dist
- python313Packages.pyotb
- python313Packages.pyotb.dist
- python313Packages.pyradiomics
- python313Packages.pyradiomics.dist
- python313Packages.simpleitk
- python313Packages.simpleitk.dist
- python313Packages.xnatpy
- python313Packages.xnatpy.dist
- simpleitk

---

Error logs: `x86_64-linux`

python312Packages.nibabel
<pre>  /build/nibabel-5.3.2/nibabel/tests/test_round_trip.py:29: RuntimeWarning: overflow encountered in cast
    arr = in_arr.astype(in_type)

nibabel/tests/test_round_trip.py: 24 warnings
  /build/nibabel-5.3.2/nibabel/arraywriters.py:512: RuntimeWarning: overflow encountered in cast
    self._inter = np.squeeze(self.scaler_dtype.type(val))

nibabel/tests/test_round_trip.py: 10 warnings
  /build/nibabel-5.3.2/nibabel/arraywriters.py:323: RuntimeWarning: overflow encountered in cast
    self._slope = np.squeeze(self.scaler_dtype.type(val))

nibabel/tests/test_round_trip.py: 104 warnings
  /build/nibabel-5.3.2/nibabel/tests/test_round_trip.py:29: RuntimeWarning: invalid value encountered in cast
    arr = in_arr.astype(in_type)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED nibabel/tests/test_processing.py::test_resample_from_to - Failed: DID NOT WARN. No warnings of type (<class 'UserWarning'>,) were emi...
FAILED nibabel/tests/test_processing.py::test_resample_to_output - Failed: DID NOT WARN. No warnings of type (<class 'UserWarning'>,) were emi...
= 2 failed, 5402 passed, 54 skipped, 45 xfailed, 6 xpassed, 27036 warnings in 60.70s (0:01:00) =</pre>

python313Packages.nibabel
<pre>  /build/nibabel-5.3.2/nibabel/tests/test_round_trip.py:29: RuntimeWarning: overflow encountered in cast
    arr = in_arr.astype(in_type)

nibabel/tests/test_round_trip.py: 24 warnings
  /build/nibabel-5.3.2/nibabel/arraywriters.py:512: RuntimeWarning: overflow encountered in cast
    self._inter = np.squeeze(self.scaler_dtype.type(val))

nibabel/tests/test_round_trip.py: 10 warnings
  /build/nibabel-5.3.2/nibabel/arraywriters.py:323: RuntimeWarning: overflow encountered in cast
    self._slope = np.squeeze(self.scaler_dtype.type(val))

nibabel/tests/test_round_trip.py: 104 warnings
  /build/nibabel-5.3.2/nibabel/tests/test_round_trip.py:29: RuntimeWarning: invalid value encountered in cast
    arr = in_arr.astype(in_type)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED nibabel/tests/test_processing.py::test_resample_from_to - Failed: DID NOT WARN. No warnings of type (<class 'UserWarning'>,) were emi...
FAILED nibabel/tests/test_processing.py::test_resample_to_output - Failed: DID NOT WARN. No warnings of type (<class 'UserWarning'>,) were emi...
= 2 failed, 5402 passed, 54 skipped, 45 xfailed, 6 xpassed, 27062 warnings in 58.45s =</pre>
