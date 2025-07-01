From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vtk: add vtk-dicom module
Date: Tue, 01 Jul 2025 04:34:45 +0000
Message-ID: <317335.c3021723901@nixpkgs.nixlore.dev>
In-Reply-To: <317335@nixpkgs.nixlore.dev>
References: <317335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317335#issuecomment-3021723901
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 317335`
Commit: `19cbd92b85fee8858c108048d93208f9035d30a9`

---
### `x86_64-linux`

  :fast_forward: 6 packages marked as broken and skipped:

- python312Packages.pydicom-seg
- python312Packages.pydicom-seg.dist
- python313Packages.pydicom-seg
- python313Packages.pydicom-seg.dist
- python313Packages.pyvista
- python313Packages.pyvista.dist

  :x: 10 packages failed to build:

- python312Packages.nipy
- python312Packages.nipy.dist
- python312Packages.pymatgen
- python312Packages.pymatgen.dist
- python312Packages.sumo
- python312Packages.sumo.dist
- python313Packages.mayavi
- python313Packages.mayavi.dist
- python313Packages.nipy
- python313Packages.nipy.dist

  :white_check_mark: 185 packages built:

- ants
- appcsxcad
- c3d
- cloudcompare
- csxcad
- elastix
- elmerfem
- exhibit
- expliot
- expliot.dist
- ezminc
- f3d
- f3d.man
- f3d_egl
- f3d_egl.man
- freecad
- gdcm
- intensity-normalization (python313Packages.intensity-normalization)
- intensity-normalization.dist (python313Packages.intensity-normalization.dist)
- itk
- itk_5_2
- libsForQt5.qcsxcad
- libsForQt5.qcsxcad.dev
- mirtk
- mrtrix
- octavePackages.dicom
- openems
- otb
- pcl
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
- python312Packages.f3d
- python312Packages.f3d.man
- python312Packages.f3d_egl
- python312Packages.f3d_egl.man
- python312Packages.fslpy
- python312Packages.fslpy.dist
- python312Packages.gdcm
- python312Packages.heudiconv
- python312Packages.heudiconv.dist
- python312Packages.highdicom
- python312Packages.highdicom.dist
- python312Packages.intensity-normalization
- python312Packages.intensity-normalization.dist
- python312Packages.itk
- python312Packages.mayavi
- python312Packages.mayavi.dist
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
- python312Packages.pyotb
- python312Packages.pyotb.dist
- python312Packages.pyradiomics
- python312Packages.pyradiomics.dist
- python312Packages.python-csxcad
- python312Packages.python-csxcad.dist
- python312Packages.python-openems
- python312Packages.python-openems.dist
- python312Packages.pyvista
- python312Packages.pyvista.dist
- python312Packages.sfepy
- python312Packages.sfepy.dist
- python312Packages.simpleitk
- python312Packages.simpleitk.dist
- python312Packages.templateflow
- python312Packages.templateflow.dist
- python312Packages.torchio
- python312Packages.torchio.dist
- python312Packages.trx-python
- python312Packages.trx-python.dist
- python312Packages.vtk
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
- python313Packages.f3d
- python313Packages.f3d.man
- python313Packages.f3d_egl
- python313Packages.f3d_egl.man
- python313Packages.fslpy
- python313Packages.fslpy.dist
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
- python313Packages.pylibjpeg-openjpeg
- python313Packages.pylibjpeg-openjpeg.dist
- python313Packages.pylibjpeg.dist
- python313Packages.pymedio
- python313Packages.pymedio.dist
- python313Packages.pynetdicom
- python313Packages.pynetdicom.dist
- python313Packages.pyorthanc
- python313Packages.pyorthanc.dist
- python313Packages.pyotb
- python313Packages.pyotb.dist
- python313Packages.pyradiomics
- python313Packages.pyradiomics.dist
- python313Packages.python-csxcad
- python313Packages.python-csxcad.dist
- python313Packages.simpleitk
- python313Packages.simpleitk.dist
- python313Packages.templateflow
- python313Packages.templateflow.dist
- python313Packages.torchio
- python313Packages.torchio.dist
- python313Packages.trx-python
- python313Packages.trx-python.dist
- python313Packages.vtk
- python313Packages.xnatpy
- python313Packages.xnatpy.dist
- rtabmap
- simpleitk
- therion
- vtk
- vtkWithQt5
- vtk_9_egl

---

Error logs: `x86_64-linux`

python312Packages.nipy
<pre>../lib/lapack_lite/dlapack_lite.c: In function ‘ilaenv_’:
../lib/lapack_lite/dlapack_lite.c:40822:23: warning: suggest parentheses around ‘&&’ within ‘||’ [-Wparentheses]
40822 |         if (ic >= 129 && ic <= 137 || ic >= 145 && ic <= 153 || ic >= 162 &&
      |             ~~~~~~~~~~^~~~~~~~~~~~
../lib/lapack_lite/dlapack_lite.c:40822:75: warning: suggest parentheses around ‘&&’ within ‘||’ [-Wparentheses]
40822 |         if (ic >= 129 && ic <= 137 || ic >= 145 && ic <= 153 || ic >= 162 &&
      |                                                                 ~~~~~~~~~~^~
40823 |                 ic <= 169) {
      |                 ~~~~~~~~~
../lib/lapack_lite/dlapack_lite.c:40827:31: warning: suggest parentheses around ‘&&’ within ‘||’ [-Wparentheses]
40827 |                 if (ic >= 129 && ic <= 137 || ic >= 145 && ic <= 153 || ic >=
      |                     ~~~~~~~~~~^~~~~~~~~~~~
../lib/lapack_lite/dlapack_lite.c:40828:29: warning: suggest parentheses around ‘&&’ within ‘||’ [-Wparentheses]
40827 |                 if (ic >= 129 && ic <= 137 || ic >= 145 && ic <= 153 || ic >=
      |                                                                         ~~~~~
40828 |                         162 && ic <= 169) {
      |                         ~~~~^~~~~~~~~~~~
ninja: build stopped: subcommand failed.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python313Packages.mayavi
<pre>Executing setuptoolsBuildPhase
setup.py build flags: ''
/nix/store/1jzascxfclrgksjdj84bf99c2m56jzk2-python3.13-setuptools-80.7.1/lib/python3.13/site-packages/setuptools/dist.py:759: SetuptoolsDeprecationWarning: License classifiers are deprecated.
!!

        ********************************************************************************
        Please consider removing the following classifiers in favor of a SPDX license expression:

        License :: OSI Approved :: BSD License

        See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
        ********************************************************************************

!!
  self._finalize_license_expression()
running bdist_wheel
running build
running build_py
Building tvtk_classes.zip
/nix/store/hlkmvpzjwj4rhiim2d6fy8cqsdbx7zhf-setuptools-build-hook/nix-support/setup-hook: line 6:    59 Segmentation fault      /nix/store/sd81bvmch7njdpwx3lkjslixcbj5mivz-python3-3.13.4/bin/python3.13 nix_run_setup "${flagsArray[@]}" bdist_wheel</pre>
