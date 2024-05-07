From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] jupyter related packages updates 2024-05-08
Date: Tue, 07 May 2024 17:13:15 +0000
Message-ID: <309869.c2098931056@nixpkgs.nixlore.dev>
In-Reply-To: <309869@nixpkgs.nixlore.dev>
References: <309869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309869#issuecomment-2098931056
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 309869` at e2b160b1 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  11 packages marked as broken and skipped:

- python311Packages.distrax
- python311Packages.elegy
- python311Packages.jupyter-contrib-nbextensions
- python311Packages.openllm
- python311Packages.pynitrokey
- python311Packages.rlax
- python311Packages.spsdk
- python311Packages.treex
- python312Packages.pynitrokey
- python312Packages.spsdk
- tts

  23 packages failed to build:

- cantor
- labplot
- napari <https://gist.github.com/natsukium/dbde33947f835c1bbb22383e3f3896a7> (python311Packages.napari)
- python311Packages.augmax <https://gist.github.com/natsukium/0fc92b6f7358b4a4b9e4f0c8527004d3>
- python311Packages.bambi <https://gist.github.com/natsukium/ad71909c55ef47e2859799b40004a9f4>
- python311Packages.cirq
- python311Packages.layoutparser
- python311Packages.orange3
- python311Packages.pdfplumber <https://gist.github.com/natsukium/80c6a62da9131378d6a66fa211805872>
- python311Packages.phik <https://gist.github.com/natsukium/c945439082ebfa99ff37b8735e9510d1>
- python312Packages.cirq
- python312Packages.experiment-utilities
- python312Packages.layoutparser
- python312Packages.manim
- python312Packages.manim-slides
- python312Packages.nbconflux <https://gist.github.com/natsukium/f43c69be0697736d3a1da02703fcc819>
- python312Packages.pdfplumber <https://gist.github.com/natsukium/b94ded221ffad92c743cf6328765899b>
- python312Packages.qgrid <https://gist.github.com/natsukium/8163fd1b8302c6bb6f5680c06e424b28>
- python312Packages.tsfresh
- python312Packages.weasel
- sage
- sageWithDoc
- wolfram-notebook

  154 packages built successfully:

- ihaskell
- inkcut
- inkscape-extensions.inkcut
- jupyter
- jupyter-all
- manim (python311Packages.manim)
- manim-slides
- nbqa
- nitrokey-app2
- opsdroid
- pynitrokey
- python311Packages.ansible-kernel
- python311Packages.arviz
- python311Packages.batchspawner
- python311Packages.bqplot
- python311Packages.bqscales
- python311Packages.cirq-ft
- python311Packages.dalle-mini
- python311Packages.datashader
- python311Packages.dm-haiku
- python311Packages.dockerspawner
- python311Packages.einops
- python311Packages.encodec
- python311Packages.experiment-utilities
- python311Packages.fastai
- python311Packages.flax
- python311Packages.folium
- python311Packages.glueviz
- python311Packages.httpx-ws
- python311Packages.ipynbname
- python311Packages.ipytablewidgets
- python311Packages.ipyvue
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
- python311Packages.jupyter-ydoc
- python311Packages.jupyterhub
- python311Packages.jupyterhub-ldapauthenticator
- python311Packages.jupyterhub-systemdspawner
- python311Packages.jupyterhub-tmpauthenticator
- python311Packages.jupyterlab
- python311Packages.jupyterlab-git
- python311Packages.jupyterlab-lsp
- python311Packages.jupyterlab-server
- python311Packages.jupytext
- python311Packages.k-diffusion
- python311Packages.labelbox
- python311Packages.livelossplot
- python311Packages.manim-slides
- python311Packages.memestra
- python311Packages.mkdocs-jupyter
- python311Packages.napari-console
- python311Packages.nbclassic
- python311Packages.nbconflux
- python311Packages.nbconvert
- python311Packages.nbdime
- python311Packages.nbexec
- python311Packages.nbsmoke
- python311Packages.nbsphinx
- python311Packages.nikola
- python311Packages.nix-kernel
- python311Packages.notebook
- python311Packages.notebook-shim
- python311Packages.notedown
- python311Packages.oauthenticator
- python311Packages.osmnx
- python311Packages.pweave
- python311Packages.pyannote-audio
- python311Packages.pycrdt
- python311Packages.pycrdt-websocket
- python311Packages.pydeck
- python311Packages.pyls-memestra
- python311Packages.pymc
- python311Packages.pymoo
- python311Packages.pytest-notebook
- python311Packages.qgrid
- python311Packages.qtconsole
- python311Packages.rotary-embedding-torch
- python311Packages.spacy
- python311Packages.spacy-loggers
- python311Packages.spacy-lookups-data
- python311Packages.spacy-transformers
- spyder (python311Packages.spyder)
- python311Packages.sqlite-anyio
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
- python312Packages.cirq-ft
- python312Packages.folium
- python312Packages.httpx-ws
- python312Packages.ipynbname
- python312Packages.ipyvue
- python312Packages.ipyvuetify
- python312Packages.jupyter-collaboration
- python312Packages.jupyter-contrib-core
- python312Packages.jupyter-lsp
- python312Packages.jupyter-server
- python312Packages.jupyter-server-fileid
- python312Packages.jupyter-server-mathjax
- python312Packages.jupyter-sphinx
- python312Packages.jupyter-ydoc
- python312Packages.jupyterlab
- python312Packages.jupyterlab-git
- python312Packages.jupyterlab-lsp
- python312Packages.jupyterlab-server
- python312Packages.jupytext
- python312Packages.labelbox
- python312Packages.livelossplot
- python312Packages.memestra
- python312Packages.mkdocs-jupyter
- python312Packages.nbconvert
- python312Packages.nbdime
- python312Packages.nbexec
- python312Packages.nbsphinx
- python312Packages.nikola
- python312Packages.nix-kernel
- python312Packages.notebook
- python312Packages.notebook-shim
- python312Packages.notedown
- python312Packages.osmnx
- python312Packages.pweave
- python312Packages.pycrdt
- python312Packages.pycrdt-websocket
- python312Packages.pyls-memestra
- python312Packages.pymoo
- python312Packages.pytest-notebook
- python312Packages.sqlite-anyio
- python312Packages.thinc
- python312Packages.unidic
- python312Packages.unstructured-api-tools
- python312Packages.vector
- python312Packages.wasabi
- quarto
- rstudio
- rstudio-server
- rstudioServerWrapper
- rstudioWrapper
