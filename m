From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [24.05] python311Packages.jupyterlab: 4.2.0 -> 4.2.5
Date: Sun, 15 Sep 2024 13:56:03 +0000
Message-ID: <342053.c2351604632@nixpkgs.nixlore.dev>
In-Reply-To: <342053@nixpkgs.nixlore.dev>
References: <342053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342053#issuecomment-2351604632
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 342053` at 843ab11a run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  13 packages marked as broken and skipped:

- python311Packages.batchspawner
- python311Packages.dockerspawner
- python311Packages.jupyter-contrib-nbextensions
- python311Packages.jupyterhub
- python311Packages.jupyterhub-ldapauthenticator
- python311Packages.jupyterhub-systemdspawner
- python311Packages.jupyterhub-tmpauthenticator
- python311Packages.k-diffusion
- python311Packages.oauthenticator
- python311Packages.tsfresh
- python312Packages.pynitrokey
- python312Packages.spsdk
- tts

  22 packages failed to build:

- nitrokey-app2
- pynitrokey (python311Packages.pynitrokey)
- python311Packages.einops <https://gist.github.com/natsukium/9016844277c658bf4d709e4441b3bb3a>
- python311Packages.encodec
- python311Packages.experiment-utilities
- python311Packages.layoutparser
- python311Packages.mkdocs-jupyter <https://gist.github.com/natsukium/e717fbf6c1d889853c2dc97a9e078586>
- python311Packages.nikola <https://gist.github.com/natsukium/1f6e67eb11a610a6eb8afdefdb8e0eff>
- python311Packages.pdfplumber
- python311Packages.pyannote-audio
- python311Packages.pytest-notebook <https://gist.github.com/natsukium/10b6fb85f7c4570fcae42ee2e6aa8c5a>
- python311Packages.rotary-embedding-torch
- python311Packages.spsdk
- python311Packages.xarray-einstats
- python312Packages.experiment-utilities
- python312Packages.layoutparser
- python312Packages.mkdocs-jupyter <https://gist.github.com/natsukium/2e6766c70c1a83b6c19cb24ef12a11c0>
- python312Packages.nikola <https://gist.github.com/natsukium/9e7819b8da2ec66d7841bc0e2282aa83>
- python312Packages.pdfplumber
- python312Packages.pytest-notebook <https://gist.github.com/natsukium/60f92eefae44985f26de3587069315a8>
- python312Packages.qgrid <https://gist.github.com/natsukium/c77052ed033c5f23230fd0ed480a3d47>
- whisper-ctranslate2

  41 packages built successfully:

- ihaskell
- jupyter
- jupyter-all
- nbqa
- python311Packages.ansible-kernel
- python311Packages.bqplot
- python311Packages.bqscales
- python311Packages.ipytablewidgets
- python311Packages.ipyvuetify
- python311Packages.jupyter
- python311Packages.jupyter-collaboration
- python311Packages.jupyter-contrib-core
- python311Packages.jupyter-nbextensions-configurator
- python311Packages.jupyterlab
- python311Packages.jupyterlab-git
- python311Packages.jupyterlab-lsp
- python311Packages.jupytext
- python311Packages.nbdime
- python311Packages.nix-kernel
- python311Packages.notebook
- python311Packages.notedown
- python311Packages.pydeck
- python311Packages.pymoo
- python311Packages.qgrid
- streamlit (python311Packages.streamlit)
- python311Packages.vector
- python311Packages.vega
- python312Packages.ipyvuetify
- python312Packages.jupyter-collaboration
- python312Packages.jupyter-contrib-core
- python312Packages.jupyterlab
- python312Packages.jupyterlab-git
- python312Packages.jupyterlab-lsp
- python312Packages.jupytext
- python312Packages.nbdime
- python312Packages.nix-kernel
- python312Packages.notebook
- python312Packages.notedown
- python312Packages.pymoo
- python312Packages.vector
- quarto

--------

Result of `nixpkgs-review pr 342053` at 843ab11a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages marked as broken and skipped:

- python311Packages.bambi
- python311Packages.distrax
- python311Packages.elegy
- python311Packages.jupyter-contrib-nbextensions
- python311Packages.openllm
- python311Packages.rlax
- python311Packages.treex
- python312Packages.pynitrokey
- python312Packages.spsdk
- tts

  3 packages failed to build:

- python312Packages.experiment-utilities
- python312Packages.qgrid <https://gist.github.com/natsukium/ccadee4c4857bba3ed2e08831b305f0e>
- wolfram-notebook

  90 packages built successfully:

- cantor
- ihaskell
- jupyter
- jupyter-all
- labplot
- manim (python311Packages.manim)
- manim-slides
- nbqa
- nitrokey-app2
- pynitrokey (python311Packages.pynitrokey)
- python311Packages.ansible-kernel
- python311Packages.arviz
- python311Packages.augmax
- python311Packages.batchspawner
- python311Packages.bqplot
- python311Packages.bqscales
- python311Packages.dalle-mini
- python311Packages.dm-haiku
- python311Packages.dockerspawner
- python311Packages.einops
- python311Packages.encodec
- python311Packages.experiment-utilities
- python311Packages.flax
- python311Packages.ipytablewidgets
- python311Packages.ipyvuetify
- python311Packages.jupyter
- python311Packages.jupyter-collaboration
- python311Packages.jupyter-contrib-core
- python311Packages.jupyter-nbextensions-configurator
- python311Packages.jupyterhub
- python311Packages.jupyterhub-ldapauthenticator
- python311Packages.jupyterhub-systemdspawner
- python311Packages.jupyterhub-tmpauthenticator
- python311Packages.jupyterlab
- python311Packages.jupyterlab-git
- python311Packages.jupyterlab-lsp
- python311Packages.jupytext
- python311Packages.k-diffusion
- python311Packages.layoutparser
- python311Packages.manim-slides
- python311Packages.mkdocs-jupyter
- python311Packages.nbdime
- python311Packages.nikola
- python311Packages.nix-kernel
- python311Packages.notebook
- python311Packages.notedown
- python311Packages.oauthenticator
- python311Packages.pdfplumber
- python311Packages.pyannote-audio
- python311Packages.pydeck
- python311Packages.pymc
- python311Packages.pymoo
- python311Packages.pytest-notebook
- python311Packages.qgrid
- python311Packages.rotary-embedding-torch
- python311Packages.spsdk
- streamlit (python311Packages.streamlit)
- python311Packages.tsfresh
- python311Packages.vector
- python311Packages.vega
- python311Packages.vqgan-jax
- python311Packages.xarray-einstats
- python312Packages.ipyvuetify
- python312Packages.jupyter-collaboration
- python312Packages.jupyter-contrib-core
- python312Packages.jupyterlab
- python312Packages.jupyterlab-git
- python312Packages.jupyterlab-lsp
- python312Packages.jupytext
- python312Packages.layoutparser
- python312Packages.manim
- python312Packages.manim-slides
- python312Packages.mkdocs-jupyter
- python312Packages.nbdime
- python312Packages.nikola
- python312Packages.nix-kernel
- python312Packages.notebook
- python312Packages.notedown
- python312Packages.pdfplumber
- python312Packages.pymoo
- python312Packages.pytest-notebook
- python312Packages.vector
- quarto
- rstudio
- rstudio-server
- rstudioServerWrapper
- rstudioWrapper
- sage
- sageWithDoc
- whisper-ctranslate2
