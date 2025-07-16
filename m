From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.nipy: fix build with deprecated numpy api
Date: Wed, 16 Jul 2025 17:20:52 +0000
Message-ID: <423726.c3079540727@nixpkgs.nixlore.dev>
In-Reply-To: <423726@nixpkgs.nixlore.dev>
References: <423726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423726#issuecomment-3079540727
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 423726`

Logs: https://github.com/qbisi/nixpkgs-review-gha/actions/runs/16325651207

---
### `x86_64-linux`

  :x: 16 packages failed to build:

- python312Packages.heudiconv
- python312Packages.heudiconv.dist
- python312Packages.nipype
- python312Packages.nipype.dist
- python312Packages.niworkflows
- python312Packages.niworkflows.dist
- python312Packages.pybids
- python312Packages.pybids.dist
- python312Packages.templateflow
- python312Packages.templateflow.dist
- python313Packages.nitime
- python313Packages.nitime.dist
- python313Packages.pybids
- python313Packages.pybids.dist
- python313Packages.templateflow
- python313Packages.templateflow.dist

  :white_check_mark: 50 packages built:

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
- python312Packages.intensity-normalization
- python312Packages.intensity-normalization.dist
- python312Packages.nibabel
- python312Packages.nibabel.dist
- python312Packages.nilearn
- python312Packages.nilearn.dist
- python312Packages.nipy
- python312Packages.nipy.dist
- python312Packages.nitime
- python312Packages.nitime.dist
- python312Packages.nitransforms
- python312Packages.nitransforms.dist
- python312Packages.pymedio
- python312Packages.pymedio.dist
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
- python313Packages.nitransforms
- python313Packages.nitransforms.dist
- python313Packages.pymedio
- python313Packages.pymedio.dist
- python313Packages.torchio
- python313Packages.torchio.dist
- python313Packages.trx-python
- python313Packages.trx-python.dist

---

Error logs: `x86_64-linux`

python313Packages.nitime
<pre>============================= test session starts ==============================
platform linux -- Python 3.13.5, pytest-8.3.5, pluggy-1.6.0
rootdir: /build/nitime-0.11
configfile: pyproject.toml
collecting ...
collecting 0 items / 1 error
collecting 54 items / 1 error
collecting 129 items / 1 error
collecting 143 items / 1 error
collected 143 items / 1 error

==================================== ERRORS ====================================
______________ ERROR collecting doc/examples/mtm_harmonic_test.py ______________
doc/examples/mtm_harmonic_test.py:149: in <module>
    phs_err = np.linalg.norm(phs_est - phs)**2
E   ValueError: operands could not be broadcast together with shapes (2,) (3,)
=========================== short test summary info ============================
ERROR doc/examples/mtm_harmonic_test.py - ValueError: operands could not be broadcast together with shapes (2,) (3,)
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
============================== 1 error in 12.33s ===============================</pre>

---
### `aarch64-linux`

  :x: 14 packages failed to build:

- python312Packages.heudiconv
- python312Packages.heudiconv.dist
- python312Packages.nipype
- python312Packages.nipype.dist
- python312Packages.niworkflows
- python312Packages.niworkflows.dist
- python312Packages.pybids
- python312Packages.pybids.dist
- python312Packages.templateflow
- python312Packages.templateflow.dist
- python313Packages.pybids
- python313Packages.pybids.dist
- python313Packages.templateflow
- python313Packages.templateflow.dist

  :white_check_mark: 40 packages built:

- python312Packages.dcmstack
- python312Packages.dcmstack.dist
- python312Packages.dicom2nifti
- python312Packages.dicom2nifti.dist
- python312Packages.dipy
- python312Packages.dipy.dist
- python312Packages.fslpy
- python312Packages.fslpy.dist
- python312Packages.nibabel
- python312Packages.nibabel.dist
- python312Packages.nilearn
- python312Packages.nilearn.dist
- python312Packages.nipy
- python312Packages.nipy.dist
- python312Packages.nitime
- python312Packages.nitime.dist
- python312Packages.nitransforms
- python312Packages.nitransforms.dist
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
- python313Packages.trx-python
- python313Packages.trx-python.dist
