From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.jupyter-server: 2.7.3 -> 2.10.1
Date: Wed, 22 Nov 2023 16:18:30 +0000
Message-ID: <262699.c1823077949@nixpkgs.nixlore.dev>
In-Reply-To: <262699@nixpkgs.nixlore.dev>
References: <262699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262699#issuecomment-1823077949
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 262699` at c2bc2096 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages marked as broken and skipped:

- python310Packages.elegy
- python310Packages.jupyter-contrib-nbextensions
- python310Packages.treex
- python310Packages.unstructured-inference
- python311Packages.elegy
- python311Packages.jupyter-contrib-nbextensions
- python311Packages.treex

  11 packages failed to build:

- python310Packages.bambi
- python310Packages.bqplot
- python310Packages.bqscales <https://gist.github.com/natsukium/e51d1c71aa35373cbea3213a10e624a1>
- python310Packages.phik <https://gist.github.com/natsukium/1f79f9f14b735379cdd57392e378440f>
- python310Packages.pymc
- python311Packages.bambi
- python311Packages.bqplot
- python311Packages.bqscales <https://gist.github.com/natsukium/5d089a28c48399d5370340097c09be98>
- python311Packages.phik <https://gist.github.com/natsukium/56a6e45a56abeabebd7632e6b93db3e9>
- python311Packages.pymc
- wolfram-notebook

  119 packages built successfully:

- cantor (libsForQt5.cantor ,plasma5Packages.cantor)
- ihaskell
- jupyter
- jupyter-all
- labplot
- manim
- nbqa
- python310Packages.ansible-kernel
- python310Packages.arviz
- python310Packages.augmax
- python310Packages.batchspawner
- python310Packages.dalle-mini
- python310Packages.dockerspawner
- python310Packages.einops
- python310Packages.encodec
- python310Packages.experiment-utilities
- python310Packages.flax
- python310Packages.ipytablewidgets
- python310Packages.jupyter
- python310Packages.jupyter-collaboration
- python310Packages.jupyter-contrib-core
- python310Packages.jupyter-lsp
- python310Packages.jupyter-nbextensions-configurator
- python310Packages.jupyter-server
- python310Packages.jupyter-server-fileid
- python310Packages.jupyter-server-mathjax
- python310Packages.jupyterhub
- python310Packages.jupyterhub-ldapauthenticator
- python310Packages.jupyterhub-systemdspawner
- python310Packages.jupyterhub-tmpauthenticator
- python310Packages.jupyterlab
- python310Packages.jupyterlab-git
- python310Packages.jupyterlab-lsp
- python310Packages.jupyterlab-server
- python310Packages.jupytext
- python310Packages.k-diffusion
- python310Packages.layoutparser
- python310Packages.mkdocs-jupyter
- python310Packages.nbclassic
- python310Packages.nbdev
- python310Packages.nbdime
- python310Packages.nikola
- python310Packages.nix-kernel
- python310Packages.notebook
- python310Packages.notebook-shim
- python310Packages.notedown
- python310Packages.oauthenticator
- python310Packages.openllm
- python310Packages.pdfplumber
- python310Packages.pydeck
- python310Packages.pymoo
- python310Packages.qgrid
- python310Packages.rotary-embedding-torch
- python310Packages.streamlit
- python310Packages.tsfresh
- python310Packages.vector
- python310Packages.vega
- python310Packages.vqgan-jax
- python310Packages.xarray-einstats
- python311Packages.ansible-kernel
- python311Packages.arviz
- python311Packages.augmax
- python311Packages.batchspawner
- python311Packages.dalle-mini
- python311Packages.dockerspawner
- python311Packages.einops
- python311Packages.encodec
- python311Packages.experiment-utilities
- python311Packages.flax
- python311Packages.ipytablewidgets
- python311Packages.jupyter
- python311Packages.jupyter-collaboration
- python311Packages.jupyter-contrib-core
- python311Packages.jupyter-lsp
- python311Packages.jupyter-nbextensions-configurator
- python311Packages.jupyter-server
- python311Packages.jupyter-server-fileid
- python311Packages.jupyter-server-mathjax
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
- python311Packages.layoutparser
- python311Packages.mkdocs-jupyter
- python311Packages.nbclassic
- python311Packages.nbdev
- python311Packages.nbdime
- python311Packages.nikola
- python311Packages.nix-kernel
- python311Packages.notebook
- python311Packages.notebook-shim
- python311Packages.notedown
- python311Packages.oauthenticator
- python311Packages.openllm
- python311Packages.pdfplumber
- python311Packages.pydeck
- python311Packages.pymoo
- python311Packages.qgrid
- python311Packages.rotary-embedding-torch
- streamlit (python311Packages.streamlit)
- python311Packages.tsfresh
- python311Packages.vector
- python311Packages.vega
- python311Packages.vqgan-jax
- python311Packages.xarray-einstats
- quarto
- rstudio
- rstudio-server
- rstudioServerWrapper
- rstudioWrapper
- sage
- sageWithDoc
- tts
