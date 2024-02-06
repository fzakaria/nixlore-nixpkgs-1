From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python311Packages.dask: 2023.12.0 -> 2024.1.1
Date: Tue, 06 Feb 2024 22:28:02 +0000
Message-ID: <285370.c1930876466@nixpkgs.nixlore.dev>
In-Reply-To: <285370@nixpkgs.nixlore.dev>
References: <285370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285370#issuecomment-1930876466
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 285370` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  16 packages marked as broken and skipped:

- home-assistant-component-tests.dremel_3d_printer
- home-assistant-component-tests.environment_canada
- python311Packages.caffeWithCuda
- python311Packages.caffeWithCuda.bin
- python311Packages.coffea
- python311Packages.coffea.dist
- python311Packages.correctionlib
- python311Packages.correctionlib.dist
- python311Packages.dm-sonnet
- python311Packages.dm-sonnet.dist
- python311Packages.stytra
- python311Packages.stytra.dist
- python311Packages.sunpy
- python311Packages.sunpy.dist
- python311Packages.tensorflow-datasets
- python311Packages.tensorflow-datasets.dist

  36 packages failed to build:

- deface
- deface.dist
- napari (python311Packages.napari)
- napari.dist (python311Packages.napari.dist)
- python311Packages.aplpy
- python311Packages.aplpy.dist
- python311Packages.clifford
- python311Packages.clifford.dist
- python311Packages.dalle-mini
- python311Packages.dalle-mini.dist
- python311Packages.dask-image
- python311Packages.dask-image.dist
- python311Packages.glueviz
- python311Packages.glueviz.dist
- python311Packages.insightface
- python311Packages.insightface.dist
- python311Packages.intake
- python311Packages.intake.dist
- python311Packages.mmcv
- python311Packages.mmcv.dist
- python311Packages.pvextractor
- python311Packages.pvextractor.dist
- python311Packages.qcodes-contrib-drivers
- python311Packages.qcodes-contrib-drivers.dist
- python311Packages.spectral-cube
- python311Packages.spectral-cube.dist
- python311Packages.textacy
- python311Packages.textacy.dist
- python311Packages.textnets
- python311Packages.textnets.dist
- python311Packages.vector
- python311Packages.vector.dist
- rclip
- rclip.dist
- tts
- tts.dist

  150 packages built:

- csvkit
- csvkit.dist
- easyocr (python311Packages.easyocr)
- easyocr.dist (python311Packages.easyocr.dist)
- hydrus
- hydrus.doc
- intensity-normalization (python311Packages.intensity-normalization)
- intensity-normalization.dist (python311Packages.intensity-normalization.dist)
- ome_zarr (python311Packages.ome-zarr)
- ome_zarr.dist (python311Packages.ome-zarr.dist)
- python311Packages.agate-sql
- python311Packages.agate-sql.dist
- python311Packages.albumentations
- python311Packages.albumentations.dist
- python311Packages.awkward
- python311Packages.awkward-cpp
- python311Packages.awkward-cpp.dist
- python311Packages.awkward.dist
- python311Packages.batchgenerators
- python311Packages.batchgenerators.dist
- python311Packages.bsuite
- python311Packages.bsuite.dist
- python311Packages.caffe
- python311Packages.caffe.bin
- python311Packages.casa-formats-io
- python311Packages.casa-formats-io.dist
- python311Packages.cf-xarray
- python311Packages.cf-xarray.dist
- python311Packages.crate
- python311Packages.crate.dist
- python311Packages.dask
- python311Packages.dask-awkward
- python311Packages.dask-awkward.dist
- python311Packages.dask-gateway
- python311Packages.dask-gateway.dist
- python311Packages.dask-glm
- python311Packages.dask-glm.dist
- python311Packages.dask-histogram
- python311Packages.dask-histogram.dist
- python311Packages.dask-jobqueue
- python311Packages.dask-jobqueue.dist
- python311Packages.dask-ml
- python311Packages.dask-ml.dist
- python311Packages.dask-mpi
- python311Packages.dask-mpi.dist
- python311Packages.dask-yarn
- python311Packages.dask-yarn.dist
- python311Packages.dask.dist
- python311Packages.datashader
- python311Packages.datashader.dist
- python311Packages.devito
- python311Packages.devito.dist
- python311Packages.distributed
- python311Packages.distributed.dist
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
- python311Packages.intake-parquet
- python311Packages.intake-parquet.dist
- python311Packages.k-diffusion
- python311Packages.k-diffusion.dist
- python311Packages.lime
- python311Packages.lime.dist
- python311Packages.moviepy
- python311Packages.moviepy.dist
- python311Packages.mplhep
- python311Packages.mplhep.dist
- python311Packages.mung
- python311Packages.mung.dist
- python311Packages.muscima
- python311Packages.muscima.dist
- python311Packages.napari-console
- python311Packages.napari-console.dist
- python311Packages.napari-svg
- python311Packages.napari-svg.dist
- python311Packages.niworkflows
- python311Packages.niworkflows.dist
- python311Packages.omrdatasettools
- python311Packages.omrdatasettools.dist
- python311Packages.open-clip-torch
- python311Packages.open-clip-torch.dist
- python311Packages.pims
- python311Packages.pims.dist
- python311Packages.psd-tools
- python311Packages.psd-tools.dist
- python311Packages.pyfftw
- python311Packages.pyfftw.dist
- python311Packages.pyrender
- python311Packages.pyrender.dist
- python311Packages.pyvista
- python311Packages.pyvista.dist
- python311Packages.qcodes
- python311Packages.qcodes.dist
- python311Packages.reproject
- python311Packages.reproject.dist
- python311Packages.scikit-image
- python311Packages.scikit-image.dist
- python311Packages.sfepy
- python311Packages.sfepy.dist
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
- python311Packages.sparse
- python311Packages.sparse.dist
- python311Packages.streamz
- python311Packages.streamz.dist
- python311Packages.stumpy
- python311Packages.stumpy.dist
- python311Packages.test-tube
- python311Packages.test-tube.dist
- python311Packages.tifffile
- python311Packages.tifffile.dist
- python311Packages.torchrl
- python311Packages.torchrl.dist
- python311Packages.tsfresh
- python311Packages.tsfresh.dist
- python311Packages.uproot
- python311Packages.uproot.dist
- python311Packages.wandb
- python311Packages.wandb.dist
- python311Packages.webdataset
- python311Packages.webdataset.dist
- tartube
- tartube-yt-dlp
- tartube-yt-dlp.dist
- tartube.dist
