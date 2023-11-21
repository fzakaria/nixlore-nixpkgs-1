From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.jupyter-events: 0.7.0 -> 0.9.0
Date: Tue, 21 Nov 2023 16:58:14 +0000
Message-ID: <268988.c1821308956@nixpkgs.nixlore.dev>
In-Reply-To: <268988@nixpkgs.nixlore.dev>
References: <268988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268988#issuecomment-1821308956
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are no new failures.

Result of `nixpkgs-review pr 268988` at f9ae83ee run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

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

  22 packages failed to build:

- python310Packages.bqplot
- python310Packages.bqscales <https://gist.github.com/natsukium/4a5e71e918e6a0ee9cb38c7c9e70890e>
- python310Packages.einops <https://gist.github.com/natsukium/0ee02be71e9d16dc074b1f0e6072195b>
- python310Packages.k-diffusion
- python310Packages.layoutparser
- python310Packages.mkdocs-jupyter <https://gist.github.com/natsukium/eb7fdc007ce76353d81e3dba9ddea05a>
- python310Packages.pdfplumber
- python310Packages.phik <https://gist.github.com/natsukium/e330b19706bea0407b6a7e38a2744501>
- python310Packages.rotary-embedding-torch
- python310Packages.tsfresh <https://gist.github.com/natsukium/3dc98be42765d3c0f74633c46547bd6e>
- python310Packages.xarray-einstats
- python311Packages.bqplot
- python311Packages.bqscales <https://gist.github.com/natsukium/582b3f6604fe80c340bc35661138df38>
- python311Packages.einops <https://gist.github.com/natsukium/d6a0fc5e34873ab205811a64789377d7>
- python311Packages.k-diffusion
- python311Packages.layoutparser
- python311Packages.mkdocs-jupyter <https://gist.github.com/natsukium/7bd79f46a4fbff45c8c1cf2560a91c44>
- python311Packages.pdfplumber
- python311Packages.phik <https://gist.github.com/natsukium/0302d8ee315bfa31fe88ea2a1cf22609>
- python311Packages.rotary-embedding-torch
- python311Packages.tsfresh <https://gist.github.com/natsukium/a0f8a125d0d65c8d861739de9f8eb379>
- python311Packages.xarray-einstats

  65 packages built successfully:

- ihaskell
- jupyter
- jupyter-all
- nbqa
- python310Packages.ansible-kernel
- python310Packages.experiment-utilities
- python310Packages.ipytablewidgets
- python310Packages.jupyter
- python310Packages.jupyter-collaboration
- python310Packages.jupyter-contrib-core
- python310Packages.jupyter-events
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
- python310Packages.pydeck
- python310Packages.pymoo
- python310Packages.qgrid
- python310Packages.streamlit
- python310Packages.vega
- python311Packages.ansible-kernel
- python311Packages.experiment-utilities
- python311Packages.ipytablewidgets
- python311Packages.jupyter
- python311Packages.jupyter-collaboration
- python311Packages.jupyter-contrib-core
- python311Packages.jupyter-events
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
- python311Packages.pydeck
- python311Packages.pymoo
- python311Packages.qgrid
- streamlit (python311Packages.streamlit)
- python311Packages.vega
- quarto

--------

Result of `nixpkgs-review pr 268988` at f9ae83ee run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- python310Packages.elegy
- python310Packages.jupyter-contrib-nbextensions
- python310Packages.treex
- python311Packages.elegy
- python311Packages.jupyter-contrib-nbextensions
- python311Packages.treex

  11 packages failed to build:

- python310Packages.bambi
- python310Packages.bqplot
- python310Packages.bqscales <https://gist.github.com/natsukium/e4b8974665cd1ca7c06cde967dce0b80>
- python310Packages.phik <https://gist.github.com/natsukium/3a9ece3fcb11f821350adc95ceda5603>
- python310Packages.pymc
- python311Packages.bambi
- python311Packages.bqplot
- python311Packages.bqscales <https://gist.github.com/natsukium/a188dc7fb61a1883a082f8aed8c279c2>
- python311Packages.phik <https://gist.github.com/natsukium/30b13fa6787394e9ea2c8fdac46d9aaf>
- python311Packages.pymc
- wolfram-notebook

  121 packages built successfully:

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
- python310Packages.jupyter-events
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
- python311Packages.jupyter-events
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
