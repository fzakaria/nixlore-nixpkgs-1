From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] jupyter related packages updates 2024-04-28
Date: Sun, 28 Apr 2024 05:45:42 +0000
Message-ID: <307396.c2081341985@nixpkgs.nixlore.dev>
In-Reply-To: <307396@nixpkgs.nixlore.dev>
References: <307396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307396#issuecomment-2081341985
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 307396` at 4388b09e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

  17 packages failed to build:

- python311Packages.augmax <https://gist.github.com/natsukium/76f77eec301ccf6a85d231f6e7ff4980>
- python311Packages.bambi
- python311Packages.layoutparser
- python311Packages.pdfplumber <https://gist.github.com/natsukium/856543426a4c53eba4f7c8e1b7c25332>
- python311Packages.phik <https://gist.github.com/natsukium/013c423847bc3c6eb931cc9587d67dc6>
- python311Packages.pyannote-audio
- python311Packages.pymc <https://gist.github.com/natsukium/769b9a36bf40448b99f348fb7c0f3c87>
- python312Packages.experiment-utilities
- python312Packages.gradio
- python312Packages.gradio-client
- python312Packages.gradio-pdf
- python312Packages.layoutparser
- python312Packages.manim-slides <https://gist.github.com/natsukium/593dd25bb041e08cdfec9df0217385dd>
- python312Packages.pdfplumber <https://gist.github.com/natsukium/86f548c7b18145905b6a70f3feb4d5e1>
- python312Packages.qgrid <https://gist.github.com/natsukium/01880549f9a64ba2e4f18bb7789ef17a>
- python312Packages.tsfresh
- wolfram-notebook

  96 packages built successfully:

- cantor
- ihaskell
- jupyter
- jupyter-all
- labplot
- manim
- manim-slides
- nbqa
- nitrokey-app2
- pynitrokey
- python311Packages.altair
- python311Packages.ansible-kernel
- python311Packages.anywidget
- python311Packages.arviz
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
- python311Packages.gradio
- python311Packages.gradio-client
- python311Packages.gradio-pdf
- python311Packages.ipycanvas
- python311Packages.ipyniivue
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
- python311Packages.jupyterlab-server
- python311Packages.jupytext
- python311Packages.k-diffusion
- python311Packages.manim-slides
- python311Packages.mkdocs-jupyter
- python311Packages.nbdev
- python311Packages.nbdime
- python311Packages.nikola
- python311Packages.nix-kernel
- python311Packages.notebook
- python311Packages.notedown
- python311Packages.oauthenticator
- python311Packages.papermill
- python311Packages.pydeck
- python311Packages.pymoo
- python311Packages.pytest-notebook
- python311Packages.qgrid
- python311Packages.rotary-embedding-torch
- streamlit (python311Packages.streamlit)
- python311Packages.tsfresh
- python311Packages.vector
- python311Packages.vega
- python311Packages.vqgan-jax
- python311Packages.xarray-einstats
- python312Packages.altair
- python312Packages.anywidget
- python312Packages.ipycanvas
- python312Packages.ipyniivue
- python312Packages.ipyvuetify
- python312Packages.jupyter-collaboration
- python312Packages.jupyter-contrib-core
- python312Packages.jupyterlab
- python312Packages.jupyterlab-git
- python312Packages.jupyterlab-lsp
- python312Packages.jupyterlab-server
- python312Packages.jupytext
- python312Packages.mkdocs-jupyter
- python312Packages.nbdev
- python312Packages.nbdime
- python312Packages.nikola
- python312Packages.nix-kernel
- python312Packages.notebook
- python312Packages.notedown
- python312Packages.papermill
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
