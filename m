From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.jupyterlab-server: 2.25.0 -> 2.25.1; rename from jupyterlab_server
Date: Sun, 12 Nov 2023 10:39:28 +0000
Message-ID: <267010.c1807087184@nixpkgs.nixlore.dev>
In-Reply-To: <267010@nixpkgs.nixlore.dev>
References: <267010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267010#issuecomment-1807087184
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are no new failures related to this PR.

Result of `nixpkgs-review pr 267010` at 6008e57f run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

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

- python310Packages.bqplot
- python310Packages.bqscales <https://gist.github.com/natsukium/6a9045064e9de27f32ae3542398f49d0>
- python310Packages.einops <https://gist.github.com/natsukium/ebc540f6e539db7fbab4e7590f727e83>
- python310Packages.jupyterlab-git <https://gist.github.com/natsukium/3c40d2876a9d22c27a2148d779830975>
- python310Packages.mkdocs-jupyter <https://gist.github.com/natsukium/3c8a02c335a5076a926715c5f7139494>
- python310Packages.phik <https://gist.github.com/natsukium/ecd2e840e4841067b769c3f0b30fe3ba>
- python310Packages.tsfresh <https://gist.github.com/natsukium/723608bc41d46c94ce169b9d3d742bef>
- python310Packages.xarray-einstats
- python311Packages.bqplot
- python311Packages.bqscales <https://gist.github.com/natsukium/c89c7e6a9fc968b185eec21c7f116a49>
- python311Packages.einops <https://gist.github.com/natsukium/194a5067ece547732f3eff3a7682a5f3>
- python311Packages.jupyterlab-git <https://gist.github.com/natsukium/623d14f0783d4b577501fb1e8bfe0c24>
- python311Packages.mkdocs-jupyter <https://gist.github.com/natsukium/7f450048b3d02c3416677023438d6e83>
- python311Packages.phik <https://gist.github.com/natsukium/27385573dbabd11423bb7270b16126e6>
- python311Packages.tsfresh <https://gist.github.com/natsukium/3cfc1bd0ea6ec855b67c9af3104f7dea>
- python311Packages.xarray-einstats

  47 packages built successfully:

- ihaskell
- jupyter
- jupyter-all
- nbqa
- python310Packages.ansible-kernel
- python310Packages.ipytablewidgets
- python310Packages.jupyter
- python310Packages.jupyter-collaboration
- python310Packages.jupyter-contrib-core
- python310Packages.jupyter-nbextensions-configurator
- python310Packages.jupyterlab
- python310Packages.jupyterlab-lsp
- python310Packages.jupyterlab-server
- python310Packages.jupytext
- python310Packages.nbdev
- python310Packages.nbdime
- python310Packages.nikola
- python310Packages.nix-kernel
- python310Packages.notebook
- python310Packages.notedown
- python310Packages.pydeck
- python310Packages.pymoo
- python310Packages.qgrid
- python310Packages.streamlit
- python310Packages.vega
- python311Packages.ansible-kernel
- python311Packages.ipytablewidgets
- python311Packages.jupyter
- python311Packages.jupyter-collaboration
- python311Packages.jupyter-contrib-core
- python311Packages.jupyter-nbextensions-configurator
- python311Packages.jupyterlab
- python311Packages.jupyterlab-lsp
- python311Packages.jupyterlab-server
- python311Packages.jupytext
- python311Packages.nbdev
- python311Packages.nbdime
- python311Packages.nikola
- python311Packages.nix-kernel
- python311Packages.notebook
- python311Packages.notedown
- python311Packages.pydeck
- python311Packages.pymoo
- python311Packages.qgrid
- streamlit (python311Packages.streamlit)
- python311Packages.vega
- quarto

--------

Result of `nixpkgs-review pr 267010` at 6008e57f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- python310Packages.elegy
- python310Packages.jupyter-contrib-nbextensions
- python310Packages.treex
- python311Packages.elegy
- python311Packages.jupyter-contrib-nbextensions
- python311Packages.treex

  7 packages failed to build:

- python310Packages.bqplot
- python310Packages.bqscales <https://gist.github.com/natsukium/a3eeabbcfe08cf69c37361aedaddb1b3>
- python310Packages.jupyterlab-git <https://gist.github.com/natsukium/2ce97ff6ebb0ca628b570e1c7413bf2f>
- python311Packages.bqplot
- python311Packages.bqscales <https://gist.github.com/natsukium/a12b2c63e7bf7b86bb0a047e34fe4425>
- python311Packages.jupyterlab-git <https://gist.github.com/natsukium/44070c0a4cf0027bc76266e917aaae91>
- wolfram-notebook

  109 packages built successfully:

- cantor
- ihaskell
- jupyter
- jupyter-all
- labplot
- manim
- nbqa
- python310Packages.ansible-kernel
- python310Packages.arviz
- python310Packages.augmax
- python310Packages.bambi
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
- python310Packages.jupyter-nbextensions-configurator
- python310Packages.jupyterhub
- python310Packages.jupyterhub-ldapauthenticator
- python310Packages.jupyterhub-systemdspawner
- python310Packages.jupyterhub-tmpauthenticator
- python310Packages.jupyterlab
- python310Packages.jupyterlab-lsp
- python310Packages.jupyterlab-server
- python310Packages.jupytext
- python310Packages.k-diffusion
- python310Packages.layoutparser
- python310Packages.mkdocs-jupyter
- python310Packages.nbdev
- python310Packages.nbdime
- python310Packages.nikola
- python310Packages.nix-kernel
- python310Packages.notebook
- python310Packages.notedown
- python310Packages.oauthenticator
- python310Packages.pdfplumber
- python310Packages.phik
- python310Packages.pydeck
- python310Packages.pymc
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
- python311Packages.bambi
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
- python311Packages.jupyter-nbextensions-configurator
- python311Packages.jupyterhub
- python311Packages.jupyterhub-ldapauthenticator
- python311Packages.jupyterhub-systemdspawner
- python311Packages.jupyterhub-tmpauthenticator
- python311Packages.jupyterlab
- python311Packages.jupyterlab-lsp
- python311Packages.jupyterlab-server
- python311Packages.jupytext
- python311Packages.k-diffusion
- python311Packages.layoutparser
- python311Packages.mkdocs-jupyter
- python311Packages.nbdev
- python311Packages.nbdime
- python311Packages.nikola
- python311Packages.nix-kernel
- python311Packages.notebook
- python311Packages.notedown
- python311Packages.oauthenticator
- python311Packages.pdfplumber
- python311Packages.phik
- python311Packages.pydeck
- python311Packages.pymc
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
