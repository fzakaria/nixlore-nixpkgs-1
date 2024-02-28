From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.overrides: 7.4.0 -> 7.6.0
Date: Wed, 28 Feb 2024 12:01:57 +0000
Message-ID: <282544.c1968836144@nixpkgs.nixlore.dev>
In-Reply-To: <282544@nixpkgs.nixlore.dev>
References: <282544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282544#issuecomment-1968836144
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 282544` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages marked as broken and skipped:

- python311Packages.elegy
- python311Packages.elegy.dist
- python311Packages.jupyter-contrib-nbextensions
- python311Packages.jupyter-contrib-nbextensions.dist
- python311Packages.openllm
- python311Packages.openllm.dist
- python311Packages.treex
- python311Packages.treex.dist

  25 packages failed to build:

- python311Packages.arviz
- python311Packages.arviz.dist
- python311Packages.augmax
- python311Packages.augmax.dist
- python311Packages.bambi
- python311Packages.bambi.dist
- python311Packages.jupyterlab-git
- python311Packages.jupyterlab-git.dist
- python311Packages.layoutparser
- python311Packages.layoutparser.dist
- python311Packages.nbdime
- python311Packages.nbdime.dist
- python311Packages.nikola
- python311Packages.nikola.dist
- python311Packages.oauthenticator
- python311Packages.oauthenticator.dist
- python311Packages.pdfplumber
- python311Packages.pdfplumber.dist
- python311Packages.pymc
- python311Packages.pymc.dist
- python312Packages.qiling
- python312Packages.qiling.dist
- tts
- tts.dist
- wolfram-notebook

  130 packages built:

- cantor (libsForQt5.cantor ,plasma5Packages.cantor)
- ihaskell
- jupyter
- jupyter-all
- labplot
- manim
- manim.dist
- nbqa
- nbqa.dist
- python311Packages.ansible-kernel
- python311Packages.ansible-kernel.dist
- python311Packages.batchspawner
- python311Packages.batchspawner.dist
- python311Packages.bqplot
- python311Packages.bqplot.dist
- python311Packages.bqscales
- python311Packages.bqscales.dist
- python311Packages.dalle-mini
- python311Packages.dalle-mini.dist
- python311Packages.distrax
- python311Packages.distrax.dist
- python311Packages.dm-haiku
- python311Packages.dm-haiku.dist
- python311Packages.dockerspawner
- python311Packages.dockerspawner.dist
- python311Packages.einops
- python311Packages.einops.dist
- python311Packages.encodec
- python311Packages.encodec.dist
- python311Packages.experiment-utilities
- python311Packages.experiment-utilities.dist
- python311Packages.flax
- python311Packages.flax.dist
- python311Packages.ipytablewidgets
- python311Packages.ipytablewidgets.dist
- python311Packages.jupyter
- python311Packages.jupyter-collaboration
- python311Packages.jupyter-collaboration.dist
- python311Packages.jupyter-contrib-core
- python311Packages.jupyter-contrib-core.dist
- python311Packages.jupyter-lsp
- python311Packages.jupyter-lsp.dist
- python311Packages.jupyter-nbextensions-configurator
- python311Packages.jupyter-nbextensions-configurator.dist
- python311Packages.jupyter-server
- python311Packages.jupyter-server-fileid
- python311Packages.jupyter-server-fileid.dist
- python311Packages.jupyter-server-mathjax
- python311Packages.jupyter-server-mathjax.dist
- python311Packages.jupyter-server.dist
- python311Packages.jupyter.dist
- python311Packages.jupyterhub
- python311Packages.jupyterhub-ldapauthenticator
- python311Packages.jupyterhub-ldapauthenticator.dist
- python311Packages.jupyterhub-systemdspawner
- python311Packages.jupyterhub-systemdspawner.dist
- python311Packages.jupyterhub-tmpauthenticator
- python311Packages.jupyterhub-tmpauthenticator.dist
- python311Packages.jupyterhub.dist
- python311Packages.jupyterlab
- python311Packages.jupyterlab-lsp
- python311Packages.jupyterlab-lsp.dist
- python311Packages.jupyterlab-server
- python311Packages.jupyterlab-server.dist
- python311Packages.jupyterlab.dist
- python311Packages.jupytext
- python311Packages.jupytext.dist
- python311Packages.k-diffusion
- python311Packages.k-diffusion.dist
- python311Packages.mkdocs-jupyter
- python311Packages.mkdocs-jupyter.dist
- python311Packages.nbclassic
- python311Packages.nbclassic.dist
- python311Packages.nbdev
- python311Packages.nbdev.dist
- python311Packages.nix-kernel
- python311Packages.nix-kernel.dist
- python311Packages.notebook
- python311Packages.notebook-shim
- python311Packages.notebook-shim.dist
- python311Packages.notebook.dist
- python311Packages.notedown
- python311Packages.notedown.dist
- python311Packages.overrides
- python311Packages.overrides.dist
- python311Packages.phik
- python311Packages.phik.dist
- python311Packages.pyarr
- python311Packages.pyarr.dist
- python311Packages.pydeck
- python311Packages.pydeck.dist
- python311Packages.pymoo
- python311Packages.pymoo.dist
- python311Packages.python-fx
- python311Packages.python-fx.dist
- python311Packages.qgrid
- python311Packages.qgrid.dist
- python311Packages.qiling
- python311Packages.qiling.dist
- python311Packages.rlax
- python311Packages.rlax.dist
- python311Packages.rotary-embedding-torch
- python311Packages.rotary-embedding-torch.dist
- streamlit (python311Packages.streamlit)
- streamlit.dist (python311Packages.streamlit.dist)
- python311Packages.tsfresh
- python311Packages.tsfresh.dist
- python311Packages.vector
- python311Packages.vector.dist
- python311Packages.vega
- python311Packages.vega.dist
- python311Packages.vqgan-jax
- python311Packages.vqgan-jax.dist
- python311Packages.xarray-einstats
- python311Packages.xarray-einstats.dist
- python312Packages.nbdev
- python312Packages.nbdev.dist
- python312Packages.overrides
- python312Packages.overrides.dist
- python312Packages.pyarr
- python312Packages.pyarr.dist
- python312Packages.python-fx
- python312Packages.python-fx.dist
- quarto
- rstudio
- rstudio-server
- rstudioServerWrapper
- rstudioWrapper
- sage
- sageWithDoc
