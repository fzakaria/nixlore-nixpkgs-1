From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jupyter related packages updates 2024-03-10
Date: Sun, 10 Mar 2024 09:26:27 +0000
Message-ID: <294660.c1987157945@nixpkgs.nixlore.dev>
In-Reply-To: <294660@nixpkgs.nixlore.dev>
References: <294660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294660#issuecomment-1987157945
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 294660` at ece1c4e6 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages marked as broken and skipped:

- python311Packages.elegy
- python311Packages.jupyter-contrib-nbextensions
- python311Packages.openllm
- python311Packages.pynitrokey
- python311Packages.spsdk
- python311Packages.treex
- python312Packages.pynitrokey
- python312Packages.spsdk

  38 packages failed to build:

- nitrokey-app2
- pynitrokey
- python311Packages.augmax <https://gist.github.com/natsukium/df2c10c351a20418b2335c0f270a0aab>
- python311Packages.cirq
- python311Packages.ffcv
- python311Packages.folium
- python311Packages.jupyterlab-git
- python311Packages.nbdime <https://gist.github.com/natsukium/e59f4d79a72767b2bd847058c6ac5a42>
- python311Packages.osmnx
- python311Packages.pytest-notebook
- python311Packages.pytorch-pfn-extras <https://gist.github.com/natsukium/90974da9a6bc8927dfea491a6686d9eb>
- python311Packages.scikit-rf <https://gist.github.com/natsukium/84ec302c159ed150f1f01daa8fbe158e>
- python311Packages.tf2onnx <https://gist.github.com/natsukium/7f4031a3e321fc98091fc1b1438227b4>
- python312Packages.folium
- python312Packages.ipyvuetify
- python312Packages.jupyter-collaboration
- python312Packages.jupyter-contrib-core
- python312Packages.jupyterlab
- python312Packages.jupyterlab-git
- python312Packages.jupyterlab-lsp
- python312Packages.jupyterlab-server
- python312Packages.jupytext
- python312Packages.mkdocs-jupyter
- python312Packages.nbconflux <https://gist.github.com/natsukium/9a1b1058e1b822fa9e3aa011616cd240>
- python312Packages.nbdime
- python312Packages.nikola
- python312Packages.nix-kernel
- python312Packages.notebook
- python312Packages.notedown
- python312Packages.paddle2onnx
- python312Packages.pytest-notebook
- python312Packages.qgrid
- python312Packages.weasel
- rocmPackages.mivisionx (rocmPackages.mivisionx-hip)
- rocmPackages.mivisionx-cpu
- rocmPackages.mivisionx-opencl
- tts
- wolfram-notebook

  146 packages built successfully:

- cantor
- deface
- easyocr (python311Packages.easyocr)
- ihaskell
- jupyter
- jupyter-all
- labplot
- manim
- nbqa
- opsdroid
- python311Packages.ansible-kernel
- python311Packages.arviz
- python311Packages.bambi
- python311Packages.batchspawner
- python311Packages.bqplot
- python311Packages.bqscales
- python311Packages.cirq-ft
- python311Packages.dalle-mini
- python311Packages.datashader
- python311Packages.devito
- python311Packages.distrax
- python311Packages.dm-haiku
- python311Packages.dockerspawner
- python311Packages.einops
- python311Packages.encodec
- python311Packages.experiment-utilities
- python311Packages.fastai
- python311Packages.fastembed
- python311Packages.flax
- python311Packages.insightface
- python311Packages.ipydatawidgets
- python311Packages.ipyparallel
- python311Packages.ipytablewidgets
- python311Packages.ipyvuetify
- python311Packages.jupyter
- python311Packages.jupyter-collaboration
- python311Packages.jupyter-contrib-core
- python311Packages.jupyter-lsp
- python311Packages.jupyter-nbextensions-configurator
- python311Packages.jupyter-server
- python311Packages.jupyter-server-fileid
- python311Packages.jupyter-server-mathjax
- python311Packages.jupyter-sphinx
- python311Packages.jupyterhub
- python311Packages.jupyterhub-ldapauthenticator
- python311Packages.jupyterhub-systemdspawner
- python311Packages.jupyterhub-tmpauthenticator
- python311Packages.jupyterlab
- python311Packages.jupyterlab-lsp
- python311Packages.jupyterlab-server
- python311Packages.jupytext
- python311Packages.k-diffusion
- python311Packages.labelbox
- python311Packages.layoutparser
- python311Packages.livelossplot
- python311Packages.memestra
- python311Packages.mkdocs-jupyter
- python311Packages.mmcv
- python311Packages.nbclassic
- python311Packages.nbconflux
- python311Packages.nbconvert
- python311Packages.nbdev
- python311Packages.nbexec
- python311Packages.nbsmoke
- python311Packages.nbsphinx
- python311Packages.nbval
- python311Packages.nikola
- python311Packages.nix-kernel
- python311Packages.notebook
- python311Packages.notebook-shim
- python311Packages.notedown
- python311Packages.oauthenticator
- python311Packages.onnx
- python311Packages.onnxconverter-common
- python311Packages.onnxmltools
- python311Packages.onnxruntime-tools
- python311Packages.pdfplumber
- python311Packages.phik
- python311Packages.pweave
- python311Packages.pyannote-audio
- python311Packages.pydeck
- python311Packages.pygmo
- python311Packages.pyls-memestra
- python311Packages.pymc
- python311Packages.pymoo
- python311Packages.qgrid
- python311Packages.rlax
- python311Packages.rotary-embedding-torch
- python311Packages.schemdraw
- python311Packages.skl2onnx
- python311Packages.spacy
- python311Packages.spacy-loggers
- python311Packages.spacy-lookups-data
- python311Packages.spacy-transformers
- spyder (python311Packages.spyder)
- streamlit (python311Packages.streamlit)
- python311Packages.textacy
- python311Packages.textnets
- python311Packages.thinc
- python311Packages.tsfresh
- python311Packages.unidic
- python311Packages.unstructured-api-tools
- python311Packages.vector
- python311Packages.vega
- python311Packages.vqgan-jax
- python311Packages.wasabi
- python311Packages.weasel
- python311Packages.xarray-einstats
- python311Packages.ziafont
- python311Packages.ziamath
- python312Packages.fastembed
- python312Packages.ipyparallel
- python312Packages.jupyter-lsp
- python312Packages.jupyter-server
- python312Packages.jupyter-server-fileid
- python312Packages.jupyter-server-mathjax
- python312Packages.jupyter-sphinx
- python312Packages.labelbox
- python312Packages.livelossplot
- python312Packages.memestra
- python312Packages.nbconvert
- python312Packages.nbdev
- python312Packages.nbexec
- python312Packages.nbsphinx
- python312Packages.nbval
- python312Packages.notebook-shim
- python312Packages.onnx
- python312Packages.onnxconverter-common
- python312Packages.onnxruntime-tools
- python312Packages.pweave
- python312Packages.pygmo
- python312Packages.schemdraw
- python312Packages.thinc
- python312Packages.unidic
- python312Packages.unstructured-api-tools
- python312Packages.wasabi
- python312Packages.ziafont
- python312Packages.ziamath
- quarto
- rocmPackages.migraphx
- rstudio
- rstudio-server
- rstudioServerWrapper
- rstudioWrapper
- sage
- sageWithDoc
