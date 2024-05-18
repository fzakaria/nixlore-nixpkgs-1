From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] jupyter updates 2024-05-18
Date: Sat, 18 May 2024 06:43:32 +0000
Message-ID: <312553.c2118665988@nixpkgs.nixlore.dev>
In-Reply-To: <312553@nixpkgs.nixlore.dev>
References: <312553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312553#issuecomment-2118665988
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 312553` at e0e3ea5d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

  14 packages failed to build:

- nitrokey-app2
- pynitrokey
- python311Packages.bambi
- python311Packages.layoutparser
- python311Packages.pdfplumber <https://gist.github.com/natsukium/c0ecb4c771b6b26abd18a15aafe7758d>
- python311Packages.pymc
- python312Packages.experiment-utilities
- python312Packages.layoutparser
- python312Packages.manim
- python312Packages.manim-slides
- python312Packages.pdfplumber <https://gist.github.com/natsukium/110092679961ff4a9ca1f058370b5b0d>
- python312Packages.qgrid <https://gist.github.com/natsukium/c0eabfc36bc6e2a942a534405ed29929>
- sageWithDoc
- wolfram-notebook

  97 packages built successfully:

- cantor
- ihaskell
- jupyter
- jupyter-all
- labplot
- manim (python311Packages.manim)
- manim-slides
- marimo (python311Packages.marimo)
- nbqa
- private-gpt
- python311Packages.altair
- python311Packages.ansible-kernel
- python311Packages.anywidget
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
- python311Packages.gradio
- python311Packages.gradio-client
- python311Packages.gradio-pdf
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
- python311Packages.private-gpt
- python311Packages.pyannote-audio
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
- python312Packages.gradio
- python312Packages.gradio-client
- python312Packages.gradio-pdf
- python312Packages.ipyniivue
- python312Packages.ipyvuetify
- python312Packages.jupyter-collaboration
- python312Packages.jupyter-contrib-core
- python312Packages.jupyterlab
- python312Packages.jupyterlab-git
- python312Packages.jupyterlab-lsp
- python312Packages.jupytext
- python312Packages.marimo
- python312Packages.mkdocs-jupyter
- python312Packages.nbdev
- python312Packages.nbdime
- python312Packages.nikola
- python312Packages.nix-kernel
- python312Packages.notebook
- python312Packages.notedown
- python312Packages.private-gpt
- python312Packages.pymoo
- python312Packages.pytest-notebook
- python312Packages.vector
- quarto
- rstudio
- rstudio-server
- rstudioServerWrapper
- rstudioWrapper
- sage

--------

Result of `nixpkgs-review pr 312553` at e0e3ea5d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  11 packages marked as broken and skipped:

- python311Packages.bambi
- python311Packages.distrax
- python311Packages.elegy
- python311Packages.jupyter-contrib-nbextensions
- python311Packages.openllm
- python311Packages.rlax
- python311Packages.treex
- python312Packages.private-gpt
- python312Packages.pynitrokey
- python312Packages.spsdk
- tts

  1 package failed to build:

- wolfram-notebook

  109 packages built successfully:

- cantor (libsForQt5.cantor ,plasma5Packages.cantor)
- ihaskell
- jupyter
- jupyter-all
- labplot
- manim (python311Packages.manim)
- manim-slides
- marimo (python311Packages.marimo)
- nbqa
- nitrokey-app2
- private-gpt
- pynitrokey (python311Packages.pynitrokey)
- python311Packages.altair
- python311Packages.ansible-kernel
- python311Packages.anywidget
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
- python311Packages.gradio
- python311Packages.gradio-client
- python311Packages.gradio-pdf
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
- python311Packages.jupytext
- python311Packages.k-diffusion
- python311Packages.layoutparser
- python311Packages.manim-slides
- python311Packages.mkdocs-jupyter
- python311Packages.nbdev
- python311Packages.nbdime
- python311Packages.nikola
- python311Packages.nix-kernel
- python311Packages.notebook
- python311Packages.notedown
- python311Packages.oauthenticator
- python311Packages.pdfplumber
- python311Packages.private-gpt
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
- python312Packages.altair
- python312Packages.anywidget
- python312Packages.experiment-utilities
- python312Packages.gradio
- python312Packages.gradio-client
- python312Packages.gradio-pdf
- python312Packages.ipyniivue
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
- python312Packages.marimo
- python312Packages.mkdocs-jupyter
- python312Packages.nbdev
- python312Packages.nbdime
- python312Packages.nikola
- python312Packages.nix-kernel
- python312Packages.notebook
- python312Packages.notedown
- python312Packages.pdfplumber
- python312Packages.pymoo
- python312Packages.pytest-notebook
- python312Packages.qgrid
- python312Packages.vector
- quarto
- rstudio
- rstudio-server
- rstudioServerWrapper
- rstudioWrapper
- sage
- sageWithDoc
