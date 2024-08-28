From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.notebook: 7.2.1 -> 7.2.2
Date: Wed, 28 Aug 2024 11:41:48 +0000
Message-ID: <337848.c2315096138@nixpkgs.nixlore.dev>
In-Reply-To: <337848@nixpkgs.nixlore.dev>
References: <337848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337848#issuecomment-2315096138
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 337848` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages marked as broken and skipped:

- python311Packages.bambi
- python311Packages.bambi.dist
- python311Packages.bayesian-optimization
- python311Packages.bayesian-optimization.dist
- python311Packages.jupyter-contrib-nbextensions
- python311Packages.jupyter-contrib-nbextensions.dist
- python312Packages.bayesian-optimization
- python312Packages.bayesian-optimization.dist
- python312Packages.jupyter-contrib-nbextensions
- python312Packages.jupyter-contrib-nbextensions.dist
- rstudio
- rstudio-server

  6 packages failed to build:

- python311Packages.ansible-kernel
- python311Packages.ansible-kernel.dist
- python312Packages.ansible-kernel
- python312Packages.ansible-kernel.dist
- sage
- sageWithDoc

  125 packages built:

- aider-chat
- aider-chat.dist
- cantor (libsForQt5.cantor ,plasma5Packages.cantor)
- jupyter
- jupyter-all
- labplot
- nbqa
- nbqa.dist
- python311Packages.arviz
- python311Packages.arviz.dist
- python311Packages.augmax
- python311Packages.augmax.dist
- python311Packages.coffea
- python311Packages.coffea.dist
- python311Packages.corner
- python311Packages.corner.dist
- python311Packages.einops
- python311Packages.einops.dist
- python311Packages.encodec
- python311Packages.encodec.dist
- python311Packages.experiment-utilities
- python311Packages.experiment-utilities.dist
- python311Packages.jupyter
- python311Packages.jupyter-book
- python311Packages.jupyter-book.dist
- python311Packages.jupyter-contrib-core
- python311Packages.jupyter-contrib-core.dist
- python311Packages.jupyter-nbextensions-configurator
- python311Packages.jupyter-nbextensions-configurator.dist
- python311Packages.jupyter.dist
- python311Packages.jupytext
- python311Packages.jupytext.dist
- python311Packages.k-diffusion
- python311Packages.k-diffusion.dist
- python311Packages.mkdocs-jupyter
- python311Packages.mkdocs-jupyter.dist
- python311Packages.nikola
- python311Packages.nikola.dist
- python311Packages.nix-kernel
- python311Packages.nix-kernel.dist
- python311Packages.notebook
- python311Packages.notebook.dist
- python311Packages.notedown
- python311Packages.notedown.dist
- python311Packages.pyannote-audio
- python311Packages.pyannote-audio.dist
- python311Packages.pydeck
- python311Packages.pydeck.dist
- python311Packages.pymc
- python311Packages.pymc.dist
- python311Packages.pymoo
- python311Packages.pymoo.dist
- python311Packages.qgrid
- python311Packages.qgrid.dist
- python311Packages.rotary-embedding-torch
- python311Packages.rotary-embedding-torch.dist
- python311Packages.skops
- python311Packages.skops.dist
- python311Packages.streamlit
- python311Packages.streamlit.dist
- python311Packages.tsfresh
- python311Packages.tsfresh.dist
- python311Packages.vector
- python311Packages.vector.dist
- python311Packages.vega
- python311Packages.vega.dist
- python311Packages.xarray-einstats
- python311Packages.xarray-einstats.dist
- python312Packages.arviz
- python312Packages.arviz.dist
- python312Packages.augmax
- python312Packages.augmax.dist
- python312Packages.coffea
- python312Packages.coffea.dist
- python312Packages.corner
- python312Packages.corner.dist
- python312Packages.einops
- python312Packages.einops.dist
- python312Packages.encodec
- python312Packages.encodec.dist
- python312Packages.experiment-utilities
- python312Packages.experiment-utilities.dist
- python312Packages.jupyter
- python312Packages.jupyter-book
- python312Packages.jupyter-book.dist
- python312Packages.jupyter-contrib-core
- python312Packages.jupyter-contrib-core.dist
- python312Packages.jupyter-nbextensions-configurator
- python312Packages.jupyter-nbextensions-configurator.dist
- python312Packages.jupyter.dist
- python312Packages.jupytext
- python312Packages.jupytext.dist
- python312Packages.mkdocs-jupyter
- python312Packages.mkdocs-jupyter.dist
- python312Packages.nikola
- python312Packages.nikola.dist
- python312Packages.nix-kernel
- python312Packages.nix-kernel.dist
- python312Packages.notebook
- python312Packages.notebook.dist
- python312Packages.notedown
- python312Packages.notedown.dist
- python312Packages.pyannote-audio
- python312Packages.pyannote-audio.dist
- python312Packages.pydeck
- python312Packages.pydeck.dist
- python312Packages.pymoo
- python312Packages.pymoo.dist
- python312Packages.qgrid
- python312Packages.qgrid.dist
- python312Packages.rotary-embedding-torch
- python312Packages.rotary-embedding-torch.dist
- python312Packages.skops
- python312Packages.skops.dist
- streamlit (python312Packages.streamlit)
- streamlit.dist (python312Packages.streamlit.dist)
- python312Packages.vector
- python312Packages.vector.dist
- python312Packages.vega
- python312Packages.vega.dist
- python312Packages.xarray-einstats
- python312Packages.xarray-einstats.dist
- quarto
- whisper-ctranslate2
- whisper-ctranslate2.dist
