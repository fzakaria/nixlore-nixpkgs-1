From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] jupyter related packages updates 2024-04-19
Date: Fri, 19 Apr 2024 06:37:37 +0000
Message-ID: <305227.c2065857401@nixpkgs.nixlore.dev>
In-Reply-To: <305227@nixpkgs.nixlore.dev>
References: <305227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305227#issuecomment-2065857401
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 305227` at 0b06eb29 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

  18 packages failed to build:

- python311Packages.augmax <https://gist.github.com/natsukium/38c54519216e6f0d23d64add367e32af>
- python311Packages.bambi
- python311Packages.encodec
- python311Packages.layoutparser
- python311Packages.pdfplumber <https://gist.github.com/natsukium/67e0026f61b44aa974efcb0e411edd92>
- python311Packages.phik <https://gist.github.com/natsukium/ba79025809af717715bd9bf02ccc5ec1>
- python311Packages.pymc <https://gist.github.com/natsukium/c4ecb7396f229495755c5880b50c57d1>
- python312Packages.experiment-utilities
- python312Packages.gradio
- python312Packages.gradio-client
- python312Packages.gradio-pdf
- python312Packages.jupyter-collaboration <https://gist.github.com/natsukium/69f8712bca22129c3e24273b63b9c177>
- python312Packages.layoutparser
- python312Packages.manim-slides <https://gist.github.com/natsukium/74722dbe1925eec35bcabafee196da26>
- python312Packages.pdfplumber <https://gist.github.com/natsukium/27918f5eee52abb4a638b9ad3e399128>
- python312Packages.qgrid <https://gist.github.com/natsukium/105f48f620229aac79ce8ce531c1159a>
- python312Packages.tsfresh
- wolfram-notebook

  102 packages built successfully:

- cantor (libsForQt5.cantor ,plasma5Packages.cantor)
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
- python311Packages.manim-slides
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
- python312Packages.ipyniivue
- python312Packages.ipyvuetify
- python312Packages.jupyter-contrib-core
- python312Packages.jupyter-lsp
- python312Packages.jupyter-server
- python312Packages.jupyter-server-fileid
- python312Packages.jupyter-server-mathjax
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
- python312Packages.notebook-shim
- python312Packages.notedown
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
