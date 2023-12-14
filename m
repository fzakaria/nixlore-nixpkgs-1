From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.jupyter-server: 2.10.1 -> 2.12.1
Date: Thu, 14 Dec 2023 07:26:46 +0000
Message-ID: <274148.c1855303733@nixpkgs.nixlore.dev>
In-Reply-To: <274148@nixpkgs.nixlore.dev>
References: <274148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274148#issuecomment-1855303733
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are no new failures.

Result of `nixpkgs-review pr 274148` at b0fdc32d run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  16 packages marked as broken and skipped:

- python310Packages.batchspawner
- python310Packages.dockerspawner
- python310Packages.jupyter-contrib-nbextensions
- python310Packages.jupyterhub
- python310Packages.jupyterhub-ldapauthenticator
- python310Packages.jupyterhub-systemdspawner
- python310Packages.jupyterhub-tmpauthenticator
- python310Packages.oauthenticator
- python311Packages.batchspawner
- python311Packages.dockerspawner
- python311Packages.jupyter-contrib-nbextensions
- python311Packages.jupyterhub
- python311Packages.jupyterhub-ldapauthenticator
- python311Packages.jupyterhub-systemdspawner
- python311Packages.jupyterhub-tmpauthenticator
- python311Packages.oauthenticator

  16 packages failed to build:

- python310Packages.einops <https://gist.github.com/natsukium/c08614679cd6a4b31963d70c5a0c2783>
- python310Packages.k-diffusion
- python310Packages.layoutparser
- python310Packages.mkdocs-jupyter <https://gist.github.com/natsukium/3e604882a4bb527b0e85e6e36b5c1359>
- python310Packages.pdfplumber
- python310Packages.rotary-embedding-torch
- python310Packages.tsfresh <https://gist.github.com/natsukium/3f9547861ae5841f4b01958278a55847>
- python310Packages.xarray-einstats
- python311Packages.einops <https://gist.github.com/natsukium/800955567ecb49f205d6439e2d417085>
- python311Packages.k-diffusion
- python311Packages.layoutparser
- python311Packages.mkdocs-jupyter <https://gist.github.com/natsukium/5253c82fb095dda8f6d90168cc82184f>
- python311Packages.pdfplumber
- python311Packages.rotary-embedding-torch
- python311Packages.tsfresh <https://gist.github.com/natsukium/43997bf887e5a855bdb0ca007aa3587b>
- python311Packages.xarray-einstats

  71 packages built successfully:

- ihaskell
- jupyter
- jupyter-all
- nbqa
- python310Packages.ansible-kernel
- python310Packages.bqplot
- python310Packages.bqscales
- python310Packages.experiment-utilities
- python310Packages.ipytablewidgets
- python310Packages.jupyter
- python310Packages.jupyter-collaboration
- python310Packages.jupyter-contrib-core
- python310Packages.jupyter-lsp
- python310Packages.jupyter-nbextensions-configurator
- python310Packages.jupyter-server
- python310Packages.jupyter-server-fileid
- python310Packages.jupyter-server-mathjax
- python310Packages.jupyterlab
- python310Packages.jupyterlab-git
- python310Packages.jupyterlab-lsp
- python310Packages.jupyterlab-server
- python310Packages.jupytext
- python310Packages.nbclassic
- python310Packages.nbdev
- python310Packages.nbdime
- python310Packages.nikola
- python310Packages.nix-kernel
- python310Packages.notebook
- python310Packages.notebook-shim
- python310Packages.notedown
- python310Packages.phik
- python310Packages.pydeck
- python310Packages.pymoo
- python310Packages.qgrid
- python310Packages.streamlit
- python310Packages.vector
- python310Packages.vega
- python311Packages.ansible-kernel
- python311Packages.bqplot
- python311Packages.bqscales
- python311Packages.experiment-utilities
- python311Packages.ipytablewidgets
- python311Packages.jupyter
- python311Packages.jupyter-collaboration
- python311Packages.jupyter-contrib-core
- python311Packages.jupyter-lsp
- python311Packages.jupyter-nbextensions-configurator
- python311Packages.jupyter-server
- python311Packages.jupyter-server-fileid
- python311Packages.jupyter-server-mathjax
- python311Packages.jupyterlab
- python311Packages.jupyterlab-git
- python311Packages.jupyterlab-lsp
- python311Packages.jupyterlab-server
- python311Packages.jupytext
- python311Packages.nbclassic
- python311Packages.nbdev
- python311Packages.nbdime
- python311Packages.nikola
- python311Packages.nix-kernel
- python311Packages.notebook
- python311Packages.notebook-shim
- python311Packages.notedown
- python311Packages.phik
- python311Packages.pydeck
- python311Packages.pymoo
- python311Packages.qgrid
- streamlit (python311Packages.streamlit)
- python311Packages.vector
- python311Packages.vega
- quarto

--------

Result of `nixpkgs-review pr 274148` at b0fdc32d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- python310Packages.elegy
- python310Packages.jupyter-contrib-nbextensions
- python310Packages.treex
- python311Packages.elegy
- python311Packages.jupyter-contrib-nbextensions
- python311Packages.treex

  18 packages failed to build:

- python310Packages.arviz
- python310Packages.augmax
- python310Packages.bambi
- python310Packages.dalle-mini
- python310Packages.flax
- python310Packages.pymc
- python310Packages.vector
- python310Packages.vqgan-jax
- python311Packages.arviz
- python311Packages.augmax
- python311Packages.bambi
- python311Packages.dalle-mini
- python311Packages.flax
- python311Packages.pymc
- python311Packages.vector
- python311Packages.vqgan-jax
- tts
- wolfram-notebook

  112 packages built successfully:

- cantor
- ihaskell
- jupyter
- jupyter-all
- labplot
- manim
- nbqa
- python310Packages.ansible-kernel
- python310Packages.batchspawner
- python310Packages.bqplot
- python310Packages.bqscales
- python310Packages.dockerspawner
- python310Packages.einops
- python310Packages.encodec
- python310Packages.experiment-utilities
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
- python310Packages.phik
- python310Packages.pydeck
- python310Packages.pymoo
- python310Packages.qgrid
- python310Packages.rotary-embedding-torch
- python310Packages.streamlit
- python310Packages.tsfresh
- python310Packages.vega
- python310Packages.xarray-einstats
- python311Packages.ansible-kernel
- python311Packages.batchspawner
- python311Packages.bqplot
- python311Packages.bqscales
- python311Packages.dockerspawner
- python311Packages.einops
- python311Packages.encodec
- python311Packages.experiment-utilities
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
- python311Packages.phik
- python311Packages.pydeck
- python311Packages.pymoo
- python311Packages.qgrid
- python311Packages.rotary-embedding-torch
- streamlit (python311Packages.streamlit)
- python311Packages.tsfresh
- python311Packages.vega
- python311Packages.xarray-einstats
- quarto
- rstudio
- rstudio-server
- rstudioServerWrapper
- rstudioWrapper
- sage
- sageWithDoc
