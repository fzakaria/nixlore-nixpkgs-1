From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python311Packages.dask: 2023.12.0 -> 2024.1.1
Date: Fri, 02 Feb 2024 17:10:04 +0000
Message-ID: <285370.c1924301045@nixpkgs.nixlore.dev>
In-Reply-To: <285370@nixpkgs.nixlore.dev>
References: <285370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285370#issuecomment-1924301045
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 285370` at 9f763367 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages marked as broken and skipped:

- home-assistant-component-tests.dremel_3d_printer
- home-assistant-component-tests.environment_canada
- python311Packages.caffeWithCuda
- python311Packages.caffeWithCuda.bin
- python311Packages.coffea
- python311Packages.dm-sonnet
- python311Packages.stytra
- python311Packages.sunpy
- python311Packages.tensorflow-datasets

  20 packages failed to build:

- deface
- napari <https://gist.github.com/natsukium/08805bcbf984eb5f7d87ac2f9a5e8183> (python311Packages.napari)
- python311Packages.aplpy <https://gist.github.com/natsukium/6af565f1592b0104e02b7a5ff90608ff>
- python311Packages.clifford <https://gist.github.com/natsukium/d40484d7a63525020b33bac2b3d830e8>
- python311Packages.dalle-mini
- python311Packages.dask-image <https://gist.github.com/natsukium/a002a124482fa2cb382abc09aad431b8>
- python311Packages.glueviz
- python311Packages.insightface
- python311Packages.intake <https://gist.github.com/natsukium/7364a85d44d09ba0950f8de323336162>
- python311Packages.mmcv
- python311Packages.pvextractor
- python311Packages.qcodes <https://gist.github.com/natsukium/a73009e5b63baa184101de4545e13943>
- python311Packages.qcodes-contrib-drivers
- python311Packages.sfepy <https://gist.github.com/natsukium/c6ae9245775655586500c027b9be80eb>
- python311Packages.spectral-cube
- python311Packages.textacy
- python311Packages.textnets
- python311Packages.torchrl <https://gist.github.com/natsukium/cbece4326c30983714d8d2c3255b2c90>
- rclip <https://gist.github.com/natsukium/032d039f6b140b1c59821da2a8334107>
- tts

  70 packages built successfully:

- csvkit
- easyocr (python311Packages.easyocr)
- hydrus
- hydrus.doc
- intensity-normalization (python311Packages.intensity-normalization)
- ome_zarr (python311Packages.ome-zarr)
- python311Packages.agate-sql
- python311Packages.albumentations
- python311Packages.batchgenerators
- python311Packages.bsuite
- python311Packages.caffe
- python311Packages.caffe.bin
- python311Packages.casa-formats-io
- python311Packages.cf-xarray
- python311Packages.crate
- python311Packages.dask
- python311Packages.dask-awkward
- python311Packages.dask-gateway
- python311Packages.dask-glm
- python311Packages.dask-histogram
- python311Packages.dask-jobqueue
- python311Packages.dask-ml
- python311Packages.dask-mpi
- python311Packages.dask-yarn
- python311Packages.datashader
- python311Packages.devito
- python311Packages.distributed
- python311Packages.dremel3dpy
- python311Packages.env-canada
- python311Packages.fastai
- python311Packages.glymur
- python311Packages.gradio
- python311Packages.gymnasium
- python311Packages.handout
- python311Packages.imagecorruptions
- python311Packages.imageio
- python311Packages.intake-parquet
- python311Packages.k-diffusion
- python311Packages.lime
- python311Packages.moviepy
- python311Packages.mung
- python311Packages.muscima
- python311Packages.napari-console
- python311Packages.napari-svg
- python311Packages.niworkflows
- python311Packages.omrdatasettools
- python311Packages.open-clip-torch
- python311Packages.pims
- python311Packages.psd-tools
- python311Packages.pyfftw
- python311Packages.pyrender
- python311Packages.pyvista
- python311Packages.reproject
- python311Packages.scikit-image
- python311Packages.skrl
- python311Packages.slicedimage
- python311Packages.spacy
- python311Packages.spacy-loggers
- python311Packages.spacy-lookups-data
- python311Packages.spacy-transformers
- python311Packages.sparse
- python311Packages.streamz
- python311Packages.stumpy
- python311Packages.test-tube
- python311Packages.tifffile
- python311Packages.tsfresh
- python311Packages.wandb
- python311Packages.webdataset
- tartube
- tartube-yt-dlp
