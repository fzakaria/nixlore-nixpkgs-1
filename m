From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] jupyter updates 2024-07-25
Date: Thu, 25 Jul 2024 14:01:28 +0000
Message-ID: <329887.c2250400792@nixpkgs.nixlore.dev>
In-Reply-To: <329887@nixpkgs.nixlore.dev>
References: <329887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329887#issuecomment-2250400792
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 329887` at db083ff0 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages marked as broken and skipped:

- python311Packages.bambi
- python311Packages.distrax
- python311Packages.elegy
- python311Packages.jupyter-contrib-nbextensions
- python311Packages.openllm
- python311Packages.rlax
- python311Packages.treex
- python312Packages.openllm

  18 packages failed to build:

- cantor
- labplot
- manim-slides <https://gist.github.com/natsukium/52ed4013bc78719c3638c8a6342a83ba>
- nbqa <https://gist.github.com/natsukium/1ded98c64aeed376ec298cabd6a1b43a>
- python311Packages.layoutparser
- python311Packages.manim-slides <https://gist.github.com/natsukium/90d5318325b6cc6bab6bdf8d8daefd36>
- python311Packages.pdfplumber
- python311Packages.pyannote-audio
- python311Packages.vector <https://gist.github.com/natsukium/399c364752b9ce018179db09cb9984bb>
- python312Packages.layoutparser
- python312Packages.manim-slides <https://gist.github.com/natsukium/20fd44cb3077b6ea384336f078c2ebbb>
- python312Packages.pdfplumber
- python312Packages.pyannote-audio
- python312Packages.vector <https://gist.github.com/natsukium/2e42847a6bf89dd62836a7fdf32dd6f5>
- sage
- sageWithDoc
- whisper-ctranslate2
- wolfram-notebook

  126 packages built successfully:

- ihaskell
- jupyter
- jupyter-all
- manim (python312Packages.manim)
- marimo (python312Packages.marimo)
- nitrokey-app2
- pynitrokey (python312Packages.pynitrokey)
- python311Packages.ansible-kernel
- python311Packages.arviz
- python311Packages.augmax
- python311Packages.batchspawner
- python311Packages.bqplot
- python311Packages.bqscales
- python311Packages.corner
- python311Packages.dm-haiku
- python311Packages.dockerspawner
- python311Packages.einops
- python311Packages.encodec
- python311Packages.evosax
- python311Packages.experiment-utilities
- python311Packages.flax
- python311Packages.flowmc
- python311Packages.ipytablewidgets
- python311Packages.ipyvuetify
- python311Packages.jupysql
- python311Packages.jupysql-plugin
- python311Packages.jupyter
- python311Packages.jupyter-collaboration
- python311Packages.jupyter-contrib-core
- python311Packages.jupyter-lsp
- python311Packages.jupyter-nbextensions-configurator
- python311Packages.jupyter-server
- python311Packages.jupyter-server-fileid
- python311Packages.jupyter-server-mathjax
- python311Packages.jupyter-ydoc
- python311Packages.jupyterhub
- python311Packages.jupyterhub-ldapauthenticator
- python311Packages.jupyterhub-systemdspawner
- python311Packages.jupyterhub-tmpauthenticator
- python311Packages.jupyterlab
- python311Packages.jupyterlab-execute-time
- python311Packages.jupyterlab-git
- python311Packages.jupyterlab-lsp
- python311Packages.jupyterlab-server
- python311Packages.jupytext
- python311Packages.manim
- python311Packages.marimo
- python311Packages.mkdocs-jupyter
- python311Packages.nbclassic
- python311Packages.nbdime
- python311Packages.nikola
- python311Packages.nix-kernel
- python311Packages.notebook
- python311Packages.notebook-shim
- python311Packages.notedown
- python311Packages.oauthenticator
- python311Packages.ploomber-extension
- python311Packages.pycrdt
- python311Packages.pycrdt-websocket
- python311Packages.pydeck
- python311Packages.pymc
- python311Packages.pymoo
- python311Packages.pynitrokey
- python311Packages.pytest-notebook
- python311Packages.qgrid
- python311Packages.rotary-embedding-torch
- python311Packages.spsdk
- python311Packages.streamlit
- python311Packages.tsfresh
- python311Packages.vega
- python311Packages.vqgan-jax
- python311Packages.xarray-einstats
- python312Packages.ansible-kernel
- python312Packages.arviz
- python312Packages.augmax
- python312Packages.batchspawner
- python312Packages.corner
- python312Packages.dockerspawner
- python312Packages.einops
- python312Packages.experiment-utilities
- python312Packages.ipyvuetify
- python312Packages.jupysql-plugin
- python312Packages.jupyter
- python312Packages.jupyter-collaboration
- python312Packages.jupyter-contrib-core
- python312Packages.jupyter-lsp
- python312Packages.jupyter-nbextensions-configurator
- python312Packages.jupyter-server
- python312Packages.jupyter-server-fileid
- python312Packages.jupyter-server-mathjax
- python312Packages.jupyter-ydoc
- python312Packages.jupyterhub
- python312Packages.jupyterhub-ldapauthenticator
- python312Packages.jupyterhub-systemdspawner
- python312Packages.jupyterhub-tmpauthenticator
- python312Packages.jupyterlab
- python312Packages.jupyterlab-execute-time
- python312Packages.jupyterlab-git
- python312Packages.jupyterlab-lsp
- python312Packages.jupyterlab-server
- python312Packages.jupytext
- python312Packages.mkdocs-jupyter
- python312Packages.nbclassic
- python312Packages.nbdime
- python312Packages.nikola
- python312Packages.nix-kernel
- python312Packages.notebook
- python312Packages.notebook-shim
- python312Packages.notedown
- python312Packages.oauthenticator
- python312Packages.ploomber-extension
- python312Packages.pycrdt
- python312Packages.pycrdt-websocket
- python312Packages.pydeck
- python312Packages.pymoo
- python312Packages.pytest-notebook
- python312Packages.qgrid
- python312Packages.rotary-embedding-torch
- python312Packages.spsdk
- streamlit (python312Packages.streamlit)
- python312Packages.xarray-einstats
- quarto
- rstudio
- rstudio-server
- rstudioServerWrapper
- rstudioWrapper
