From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.imageio: 2.33.0 -> 2.33.1
Date: Mon, 11 Dec 2023 07:44:56 +0000
Message-ID: <273488.c1849485533@nixpkgs.nixlore.dev>
In-Reply-To: <273488@nixpkgs.nixlore.dev>
References: <273488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273488#issuecomment-1849485533
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 273488` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  22 packages marked as broken and skipped:

- python310Packages.caffe
- python310Packages.caffe.bin
- python310Packages.caffeWithCuda
- python310Packages.caffeWithCuda.bin
- python310Packages.dm-sonnet
- python310Packages.dm-sonnet.dist
- python310Packages.stytra
- python310Packages.stytra.dist
- python310Packages.sunpy
- python310Packages.sunpy.dist
- python310Packages.tensorflow-datasets
- python310Packages.tensorflow-datasets.dist
- python311Packages.caffeWithCuda
- python311Packages.caffeWithCuda.bin
- python311Packages.dm-sonnet
- python311Packages.dm-sonnet.dist
- python311Packages.stytra
- python311Packages.stytra.dist
- python311Packages.sunpy
- python311Packages.sunpy.dist
- python311Packages.tensorflow-datasets
- python311Packages.tensorflow-datasets.dist

  8 packages failed to build:

- python310Packages.bsuite
- python310Packages.bsuite.dist
- python310Packages.rlax
- python310Packages.rlax.dist
- python311Packages.bsuite
- python311Packages.bsuite.dist
- python311Packages.rlax
- python311Packages.rlax.dist

  176 packages built:

- deface
- deface.dist
- easyocr (python311Packages.easyocr)
- easyocr.dist (python311Packages.easyocr.dist)
- hydrus
- hydrus.doc
- intensity-normalization (python311Packages.intensity-normalization)
- intensity-normalization.dist (python311Packages.intensity-normalization.dist)
- napari (python311Packages.napari)
- napari.dist (python311Packages.napari.dist)
- ome_zarr (python311Packages.ome-zarr)
- ome_zarr.dist (python311Packages.ome-zarr.dist)
- python310Packages.albumentations
- python310Packages.albumentations.dist
- python310Packages.aplpy
- python310Packages.aplpy.dist
- python310Packages.batchgenerators
- python310Packages.batchgenerators.dist
- python310Packages.boxx
- python310Packages.boxx.dist
- python310Packages.bpycv
- python310Packages.bpycv.dist
- python310Packages.dask-image
- python310Packages.dask-image.dist
- python310Packages.dremel3dpy
- python310Packages.dremel3dpy.dist
- python310Packages.easyocr
- python310Packages.easyocr.dist
- python310Packages.env-canada
- python310Packages.env-canada.dist
- python310Packages.glueviz
- python310Packages.glueviz.dist
- python310Packages.glymur
- python310Packages.glymur.dist
- python310Packages.gradio
- python310Packages.gradio.dist
- python310Packages.gymnasium
- python310Packages.gymnasium.dist
- python310Packages.handout
- python310Packages.handout.dist
- python310Packages.imagecorruptions
- python310Packages.imagecorruptions.dist
- python310Packages.imageio
- python310Packages.imageio.dist
- python310Packages.insightface
- python310Packages.insightface.dist
- python310Packages.intensity-normalization
- python310Packages.intensity-normalization.dist
- python310Packages.k-diffusion
- python310Packages.k-diffusion.dist
- python310Packages.lime
- python310Packages.lime.dist
- python310Packages.moviepy
- python310Packages.moviepy.dist
- python310Packages.mung
- python310Packages.mung.dist
- python310Packages.muscima
- python310Packages.muscima.dist
- python310Packages.napari
- python310Packages.napari-console
- python310Packages.napari-console.dist
- python310Packages.napari-svg
- python310Packages.napari-svg.dist
- python310Packages.napari.dist
- python310Packages.ome-zarr
- python310Packages.ome-zarr.dist
- python310Packages.omrdatasettools
- python310Packages.omrdatasettools.dist
- python310Packages.open-clip-torch
- python310Packages.open-clip-torch.dist
- python310Packages.pims
- python310Packages.pims.dist
- python310Packages.psd-tools
- python310Packages.psd-tools.dist
- python310Packages.pvextractor
- python310Packages.pvextractor.dist
- python310Packages.pyrender
- python310Packages.pyrender.dist
- python310Packages.pyvista
- python310Packages.pyvista.dist
- python310Packages.scikit-image
- python310Packages.scikit-image.dist
- python310Packages.sfepy
- python310Packages.sfepy.dist
- python310Packages.skrl
- python310Packages.skrl.dist
- python310Packages.slicedimage
- python310Packages.slicedimage.dist
- python310Packages.spectral-cube
- python310Packages.spectral-cube.dist
- python310Packages.test-tube
- python310Packages.test-tube.dist
- python310Packages.webdataset
- python310Packages.webdataset.dist
- python310Packages.zcs
- python310Packages.zcs.dist
- python311Packages.albumentations
- python311Packages.albumentations.dist
- python311Packages.aplpy
- python311Packages.aplpy.dist
- python311Packages.batchgenerators
- python311Packages.batchgenerators.dist
- python311Packages.caffe
- python311Packages.caffe.bin
- python311Packages.dask-image
- python311Packages.dask-image.dist
- python311Packages.dremel3dpy
- python311Packages.dremel3dpy.dist
- python311Packages.env-canada
- python311Packages.env-canada.dist
- python311Packages.glueviz
- python311Packages.glueviz.dist
- python311Packages.glymur
- python311Packages.glymur.dist
- python311Packages.gradio
- python311Packages.gradio.dist
- python311Packages.gymnasium
- python311Packages.gymnasium.dist
- python311Packages.handout
- python311Packages.handout.dist
- python311Packages.imagecorruptions
- python311Packages.imagecorruptions.dist
- python311Packages.imageio
- python311Packages.imageio.dist
- python311Packages.insightface
- python311Packages.insightface.dist
- python311Packages.k-diffusion
- python311Packages.k-diffusion.dist
- python311Packages.lime
- python311Packages.lime.dist
- python311Packages.moviepy
- python311Packages.moviepy.dist
- python311Packages.mung
- python311Packages.mung.dist
- python311Packages.muscima
- python311Packages.muscima.dist
- python311Packages.napari-console
- python311Packages.napari-console.dist
- python311Packages.napari-svg
- python311Packages.napari-svg.dist
- python311Packages.omrdatasettools
- python311Packages.omrdatasettools.dist
- python311Packages.open-clip-torch
- python311Packages.open-clip-torch.dist
- python311Packages.pims
- python311Packages.pims.dist
- python311Packages.psd-tools
- python311Packages.psd-tools.dist
- python311Packages.pvextractor
- python311Packages.pvextractor.dist
- python311Packages.pyrender
- python311Packages.pyrender.dist
- python311Packages.pyvista
- python311Packages.pyvista.dist
- python311Packages.scikit-image
- python311Packages.scikit-image.dist
- python311Packages.sfepy
- python311Packages.sfepy.dist
- python311Packages.skrl
- python311Packages.skrl.dist
- python311Packages.slicedimage
- python311Packages.slicedimage.dist
- python311Packages.spectral-cube
- python311Packages.spectral-cube.dist
- python311Packages.test-tube
- python311Packages.test-tube.dist
- python311Packages.webdataset
- python311Packages.webdataset.dist
- rclip
- rclip.dist
- tartube
- tartube-yt-dlp
- tartube-yt-dlp.dist
- tartube.dist
- tts
- tts.dist
