From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] jupyter related packages updates 2024-01-20
Date: Sat, 03 Feb 2024 02:53:17 +0000
Message-ID: <282199.c1925031942@nixpkgs.nixlore.dev>
In-Reply-To: <282199@nixpkgs.nixlore.dev>
References: <282199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282199#issuecomment-1925031942
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 282199` at ef37bad1 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages marked as broken and skipped:

- piper-train
- python311Packages.elegy
- python311Packages.jupyter-contrib-nbextensions
- python311Packages.kmapper
- python311Packages.labelbox
- python311Packages.openllm
- python311Packages.scikit-tda
- python311Packages.stytra
- python311Packages.treex
- python312Packages.nbdev

  57 packages failed to build:

- aitrack
- coconut (python311Packages.coconut)
- deface
- livecaptions
- monado
- napari <https://gist.github.com/natsukium/ccfbee202bfb86826e39a28456b06f4f> (python311Packages.napari)
- obs-studio-plugins.obs-backgroundremoval
- onnxruntime <https://gist.github.com/natsukium/e53d7c3b17f43c52713cdaebfffa5081>
- onnxruntime.dev <https://gist.github.com/natsukium/12fb16c6fc6b4054c1694122d64e5fe5>
- opencomposite-helper
- piper-phonemize
- piper-tts
- python311Packages.ax
- python311Packages.bambi
- python311Packages.cirq
- python311Packages.dalle-mini
- python311Packages.distrax
- python311Packages.dm-haiku
- python311Packages.fastembed
- python311Packages.faster-whisper
- python311Packages.ffcv
- python311Packages.flax <https://gist.github.com/natsukium/824039872c0fbcdf02a153ff74293ae9>
- python311Packages.glueviz
- python311Packages.ibis-framework <https://gist.github.com/natsukium/684cf00c5d11d1645d8e28caa59f782f>
- python311Packages.ilua <https://gist.github.com/natsukium/38a86377f46cc88a0b4c3d85d0a36124>
- python311Packages.insightface
- python311Packages.jupyterlab-git
- python311Packages.layoutparser
- python311Packages.mmcv
- python311Packages.nbdime <https://gist.github.com/natsukium/2a5493350d2b119a0721a3da53e893c3>
- python311Packages.onnxruntime
- python311Packages.pdfplumber
- python311Packages.piper-phonemize
- python311Packages.pydeck <https://gist.github.com/natsukium/5684f85da6f1323a7ca9a4fbf3d54088>
- python311Packages.pytorch-pfn-extras <https://gist.github.com/natsukium/764ce0f23254d30176f51376bff69c54>
- python311Packages.qcodes-contrib-drivers <https://gist.github.com/natsukium/7bbc9680fd4b79eeea102f860354aa65>
- python311Packages.rlax
- python311Packages.schemdraw
- python311Packages.scikit-rf <https://gist.github.com/natsukium/d9f1061a9fba72de29cf3e866ba7abb9>
- streamlit (python311Packages.streamlit)
- python311Packages.testbook <https://gist.github.com/natsukium/68bd7338eb5cca26804830bde919100e>
- python311Packages.textacy
- python311Packages.textnets
- python311Packages.tf2onnx
- python311Packages.vector
- python311Packages.vqgan-jax
- python311Packages.ziafont <https://gist.github.com/natsukium/5c268fb6379759605776ba158618c1f7>
- python311Packages.ziamath
- python312Packages.piper-phonemize
- rocmPackages.mivisionx <https://gist.github.com/natsukium/ebb136e8b40ac52c336df0d44a1a6d89> (rocmPackages.mivisionx-hip ,rocmPackages_5.mivisionx ,rocmPackages_5.mivisionx-hip)
- rocmPackages.mivisionx-cpu <https://gist.github.com/natsukium/395f926f9f715b1306dccb8b680b0181> (rocmPackages_5.mivisionx-cpu)
- rocmPackages.mivisionx-opencl <https://gist.github.com/natsukium/dbffb777a1cf588ee56e701241fef60e> (rocmPackages_5.mivisionx-opencl)
- sage
- sageWithDoc
- tts
- whisper-ctranslate2
- wolfram-notebook

  132 packages built successfully:

- cantor (libsForQt5.cantor ,plasma5Packages.cantor)
- easyocr (python311Packages.easyocr)
- ihaskell
- inkcut
- inkscape-extensions.inkcut
- jupyter
- jupyter-all
- labplot
- manim
- nbqa
- open-interpreter (python311Packages.open-interpreter)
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
- python311Packages.comm
- python311Packages.cufflinks
- python311Packages.datashader
- python311Packages.devito
- python311Packages.dockerspawner
- python311Packages.duckdb-engine
- python311Packages.einops
- python311Packages.encodec
- python311Packages.experiment-utilities
- python311Packages.fastai
- python311Packages.folium
- python311Packages.gradio
- python311Packages.gradio-client
- python311Packages.gradio-pdf
- python311Packages.ipycanvas
- python311Packages.ipydatawidgets
- python311Packages.ipykernel
- python311Packages.ipympl
- python311Packages.ipynbname
- python311Packages.ipyniivue
- python311Packages.ipyparallel
- python311Packages.ipytablewidgets
- python311Packages.ipython-sql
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
- python311Packages.jupytext
- python311Packages.k-diffusion
- python311Packages.lightparam
- python311Packages.livelossplot
- python311Packages.memestra
- python311Packages.metakernel
- python311Packages.mkdocs-jupyter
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
- python311Packages.phik
- python311Packages.potentials
- python311Packages.pweave
- python311Packages.pygmo
- python311Packages.pyls-memestra
- python311Packages.pymc
- python311Packages.pymoo
- python311Packages.qcodes
- python311Packages.qgrid
- python311Packages.qtconsole
- python311Packages.rotary-embedding-torch
- python311Packages.skl2onnx
- python311Packages.spacy
- python311Packages.spacy-loggers
- python311Packages.spacy-lookups-data
- python311Packages.spacy-transformers
- spyder (python311Packages.spyder)
- python311Packages.spyder-kernels
- python311Packages.thinc
- python311Packages.tsfresh
- python311Packages.unidic
- python311Packages.unstructured-api-tools
- python311Packages.vega
- python311Packages.wasabi
- python311Packages.weasel
- python311Packages.xarray-einstats
- python312Packages.comm
- quarto
- rocmPackages.migraphx (rocmPackages_5.migraphx)
- rstudio
- rstudio-server
- rstudioServerWrapper
- rstudioWrapper
