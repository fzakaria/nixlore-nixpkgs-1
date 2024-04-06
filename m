From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pillow-heif: 0.15.0 -> 0.16.0
Date: Sat, 06 Apr 2024 18:44:09 +0000
Message-ID: <300858.c2041164533@nixpkgs.nixlore.dev>
In-Reply-To: <300858@nixpkgs.nixlore.dev>
References: <300858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300858#issuecomment-2041164533
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 300858` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages marked as broken and skipped:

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
- python312Packages.sunpy
- python312Packages.sunpy.dist

  42 packages failed to build:

- napari (python311Packages.napari)
- napari.dist (python311Packages.napari.dist)
- ome_zarr (python311Packages.ome-zarr)
- ome_zarr.dist (python311Packages.ome-zarr.dist)
- python311Packages.aplpy
- python311Packages.aplpy.dist
- python311Packages.dask-image
- python311Packages.dask-image.dist
- python311Packages.glueviz
- python311Packages.glueviz.dist
- python311Packages.niworkflows
- python311Packages.niworkflows.dist
- python311Packages.pvextractor
- python311Packages.pvextractor.dist
- python311Packages.sfepy
- python311Packages.sfepy.dist
- python311Packages.spectral-cube
- python311Packages.spectral-cube.dist
- python311Packages.torchrl
- python311Packages.torchrl.dist
- python312Packages.aplpy
- python312Packages.aplpy.dist
- python312Packages.dask-image
- python312Packages.dask-image.dist
- python312Packages.glymur
- python312Packages.glymur.dist
- python312Packages.gradio
- python312Packages.gradio.dist
- python312Packages.gymnasium
- python312Packages.gymnasium.dist
- python312Packages.insightface
- python312Packages.insightface.dist
- python312Packages.ome-zarr
- python312Packages.ome-zarr.dist
- python312Packages.sfepy
- python312Packages.sfepy.dist
- python312Packages.spectral-cube
- python312Packages.spectral-cube.dist
- python312Packages.torchrl
- python312Packages.torchrl.dist
- tts
- tts.dist

  170 packages built:

- backgroundremover
- backgroundremover.dist
- deface
- deface.dist
- easyocr (python311Packages.easyocr)
- easyocr.dist (python311Packages.easyocr.dist)
- home-assistant-component-tests.dremel_3d_printer
- home-assistant-component-tests.environment_canada
- hydrus
- hydrus.doc
- intensity-normalization (python311Packages.intensity-normalization)
- intensity-normalization.dist (python311Packages.intensity-normalization.dist)
- python311Packages.albumentations
- python311Packages.albumentations.dist
- python311Packages.batchgenerators
- python311Packages.batchgenerators.dist
- python311Packages.bsuite
- python311Packages.bsuite.dist
- python311Packages.caffe
- python311Packages.caffe.bin
- python311Packages.dalle-mini
- python311Packages.dalle-mini.dist
- python311Packages.dremel3dpy
- python311Packages.dremel3dpy.dist
- python311Packages.env-canada
- python311Packages.env-canada.dist
- python311Packages.fastai
- python311Packages.fastai.dist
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
- python311Packages.pillow-heif
- python311Packages.pillow-heif.dist
- python311Packages.pims
- python311Packages.pims.dist
- python311Packages.psd-tools
- python311Packages.psd-tools.dist
- python311Packages.pyrender
- python311Packages.pyrender.dist
- python311Packages.pyvista
- python311Packages.pyvista.dist
- python311Packages.scikit-image
- python311Packages.scikit-image.dist
- python311Packages.skrl
- python311Packages.skrl.dist
- python311Packages.slicedimage
- python311Packages.slicedimage.dist
- python311Packages.spacy
- python311Packages.spacy-loggers
- python311Packages.spacy-loggers.dist
- python311Packages.spacy-lookups-data
- python311Packages.spacy-lookups-data.dist
- python311Packages.spacy-transformers
- python311Packages.spacy-transformers.dist
- python311Packages.spacy.dist
- python311Packages.test-tube
- python311Packages.test-tube.dist
- python311Packages.textacy
- python311Packages.textacy.dist
- python311Packages.textnets
- python311Packages.textnets.dist
- python311Packages.wagtail
- python311Packages.wagtail-factories
- python311Packages.wagtail-factories.dist
- python311Packages.wagtail-localize
- python311Packages.wagtail-localize.dist
- python311Packages.wagtail-modeladmin
- python311Packages.wagtail-modeladmin.dist
- python311Packages.wagtail.dist
- python311Packages.wandb
- python311Packages.wandb.dist
- python311Packages.webdataset
- python311Packages.webdataset.dist
- python311Packages.willow
- python311Packages.willow.dist
- python312Packages.albumentations
- python312Packages.albumentations.dist
- python312Packages.batchgenerators
- python312Packages.batchgenerators.dist
- python312Packages.bsuite
- python312Packages.bsuite.dist
- python312Packages.dremel3dpy
- python312Packages.dremel3dpy.dist
- python312Packages.easyocr
- python312Packages.easyocr.dist
- python312Packages.env-canada
- python312Packages.env-canada.dist
- python312Packages.handout
- python312Packages.handout.dist
- python312Packages.imagecorruptions
- python312Packages.imagecorruptions.dist
- python312Packages.imageio
- python312Packages.imageio.dist
- python312Packages.lime
- python312Packages.lime.dist
- python312Packages.moviepy
- python312Packages.moviepy.dist
- python312Packages.mung
- python312Packages.mung.dist
- python312Packages.muscima
- python312Packages.muscima.dist
- python312Packages.napari-svg
- python312Packages.napari-svg.dist
- python312Packages.omrdatasettools
- python312Packages.omrdatasettools.dist
- python312Packages.open-clip-torch
- python312Packages.open-clip-torch.dist
- python312Packages.pillow-heif
- python312Packages.pillow-heif.dist
- python312Packages.pims
- python312Packages.pims.dist
- python312Packages.psd-tools
- python312Packages.psd-tools.dist
- python312Packages.pyrender
- python312Packages.pyrender.dist
- python312Packages.pyvista
- python312Packages.pyvista.dist
- python312Packages.scikit-image
- python312Packages.scikit-image.dist
- python312Packages.slicedimage
- python312Packages.slicedimage.dist
- python312Packages.test-tube
- python312Packages.test-tube.dist
- python312Packages.wagtail
- python312Packages.wagtail-factories
- python312Packages.wagtail-factories.dist
- python312Packages.wagtail-localize
- python312Packages.wagtail-localize.dist
- python312Packages.wagtail-modeladmin
- python312Packages.wagtail-modeladmin.dist
- python312Packages.wagtail.dist
- python312Packages.webdataset
- python312Packages.webdataset.dist
- python312Packages.willow
- python312Packages.willow.dist
- rclip
- rclip.dist
- tartube
- tartube-yt-dlp
- tartube-yt-dlp.dist
- tartube.dist

All failures are present on hydra
