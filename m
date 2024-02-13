From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] jupyter related packages updates 2024-02-14
Date: Tue, 13 Feb 2024 22:28:23 +0000
Message-ID: <288582.c1942744473@nixpkgs.nixlore.dev>
In-Reply-To: <288582@nixpkgs.nixlore.dev>
References: <288582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288582#issuecomment-1942744473
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 288582` at 3cc0e126 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages marked as broken and skipped:

- python311Packages.elegy
- python311Packages.jupyter-contrib-nbextensions
- python311Packages.kmapper
- python311Packages.labelbox
- python311Packages.openllm
- python311Packages.scikit-tda
- python311Packages.stytra
- python311Packages.treex
- python312Packages.nbdev

  30 packages failed to build:

- coconut (python311Packages.coconut)
- napari <https://gist.github.com/natsukium/db3a6210ee81bdbed5c0a0ac75e02ead> (python311Packages.napari)
- open-interpreter (python311Packages.open-interpreter)
- python311Packages.ax
- python311Packages.bambi
- python311Packages.cirq
- python311Packages.dalle-mini
- python311Packages.distrax
- python311Packages.dm-haiku
- python311Packages.ffcv
- python311Packages.flax
- python311Packages.glueviz
- python311Packages.jupyterlab-git
- python311Packages.k-diffusion
- python311Packages.nbdime <https://gist.github.com/natsukium/bffbcab927642ae544489b0da545bccf>
- python311Packages.pydeck <https://gist.github.com/natsukium/d5e5b200e0d9855f10f42cbb47fab133>
- python311Packages.pymc
- python311Packages.pytorch-pfn-extras <https://gist.github.com/natsukium/3719965622c04d64faace280beb25c52>
- python311Packages.qcodes-contrib-drivers <https://gist.github.com/natsukium/f40a6e77e9789caf14dc1928ed817df3>
- python311Packages.rlax
- streamlit (python311Packages.streamlit)
- python311Packages.textacy
- python311Packages.textnets <https://gist.github.com/natsukium/437141c951537ef1e85b5a81268fface>
- python311Packages.tf2onnx
- python311Packages.vqgan-jax
- rocmPackages.mivisionx (rocmPackages.mivisionx-hip)
- rocmPackages.mivisionx-cpu
- rocmPackages.mivisionx-opencl
- tts <https://gist.github.com/natsukium/970e9584f459c12f6e9dfc55d3c2b59a>
- wolfram-notebook

  144 packages built successfully:

- cantor
- deface
- easyocr (python311Packages.easyocr)
- ihaskell
- inkcut
- inkscape-extensions.inkcut
- jupyter
- jupyter-all
- labplot
- manim
- nbqa
- opsdroid
- python311Packages.altair
- python311Packages.ansible-kernel
- python311Packages.anywidget
- python311Packages.arviz
- python311Packages.atomman
- python311Packages.augmax
- python311Packages.bash-kernel
- python311Packages.batchspawner
- python311Packages.bqplot
- python311Packages.bqscales
- python311Packages.calysto
- python311Packages.calysto-scheme
- python311Packages.cirq-ft
- python311Packages.cufflinks
- python311Packages.datashader
- python311Packages.devito
- python311Packages.dockerspawner
- python311Packages.einops
- python311Packages.encodec
- python311Packages.experiment-utilities
- python311Packages.fastai
- python311Packages.folium
- python311Packages.gradio
- python311Packages.gradio-client
- python311Packages.gradio-pdf
- python311Packages.ilua
- python311Packages.insightface
- python311Packages.ipycanvas
- python311Packages.ipydatawidgets
- python311Packages.ipykernel
- python311Packages.ipympl
- python311Packages.ipynbname
- python311Packages.ipyniivue
- python311Packages.ipyparallel
- python311Packages.ipytablewidgets
- python311Packages.ipyvue
- python311Packages.ipyvuetify
- python311Packages.ipywidgets
- python311Packages.jupyter
- python311Packages.jupyter-book
- python311Packages.jupyter-c-kernel
- python311Packages.jupyter-collaboration
- python311Packages.jupyter-console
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
- python311Packages.jupyterlab-widgets
- python311Packages.jupytext
- python311Packages.layoutparser
- python311Packages.lightparam
- python311Packages.livelossplot
- python311Packages.memestra
- python311Packages.metakernel
- python311Packages.mkdocs-jupyter
- python311Packages.mmcv
- python311Packages.myst-nb
- python311Packages.napari-console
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
- python311Packages.orange3
- python311Packages.osmnx
- python311Packages.papermill
- python311Packages.pdfplumber
- python311Packages.phik
- python311Packages.potentials
- python311Packages.pweave
- python311Packages.pygmo
- python311Packages.pyls-memestra
- python311Packages.pymoo
- python311Packages.qcodes
- python311Packages.qgrid
- python311Packages.qtconsole
- python311Packages.rotary-embedding-torch
- python311Packages.schemdraw
- python311Packages.scikit-rf
- python311Packages.skl2onnx
- python311Packages.spacy
- python311Packages.spacy-loggers
- python311Packages.spacy-lookups-data
- python311Packages.spacy-transformers
- spyder (python311Packages.spyder)
- python311Packages.spyder-kernels
- python311Packages.testbook
- python311Packages.thinc
- python311Packages.tsfresh
- python311Packages.unidic
- python311Packages.unstructured-api-tools
- python311Packages.vector
- python311Packages.vega
- python311Packages.wasabi
- python311Packages.weasel
- python311Packages.widgetsnbextension
- python311Packages.xarray-einstats
- python311Packages.ziafont
- python311Packages.ziamath
- python312Packages.jupyterlab-widgets
- python312Packages.widgetsnbextension
- quarto
- rocmPackages.migraphx
- rstudio
- rstudio-server
- rstudioServerWrapper
- rstudioWrapper
- sage
- sageWithDoc
