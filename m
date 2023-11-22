From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.jupyter-server: 2.7.3 -> 2.10.1
Date: Wed, 22 Nov 2023 10:49:18 +0000
Message-ID: <262699.c1822533463@nixpkgs.nixlore.dev>
In-Reply-To: <262699@nixpkgs.nixlore.dev>
References: <262699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262699#issuecomment-1822533463
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are no new failures on aarch64-darwin.

Result of `nixpkgs-review pr 262699` at c2bc2096 run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  23 packages marked as broken and skipped:

- manim
- python310Packages.batchspawner
- python310Packages.dockerspawner
- python310Packages.encodec
- python310Packages.jupyter-contrib-nbextensions
- python310Packages.jupyterhub
- python310Packages.jupyterhub-ldapauthenticator
- python310Packages.jupyterhub-systemdspawner
- python310Packages.jupyterhub-tmpauthenticator
- python310Packages.oauthenticator
- python310Packages.openllm
- python310Packages.unstructured-inference
- python311Packages.batchspawner
- python311Packages.dockerspawner
- python311Packages.encodec
- python311Packages.jupyter-contrib-nbextensions
- python311Packages.jupyterhub
- python311Packages.jupyterhub-ldapauthenticator
- python311Packages.jupyterhub-systemdspawner
- python311Packages.jupyterhub-tmpauthenticator
- python311Packages.oauthenticator
- python311Packages.openllm
- tts

  22 packages failed to build:

- python310Packages.bqplot
- python310Packages.bqscales <https://gist.github.com/natsukium/c4362bc4b3d0e6d97d2c6697d9d65280>
- python310Packages.einops <https://gist.github.com/natsukium/8bbfd8728db3dc0e77b8989bd96d14fc>
- python310Packages.k-diffusion
- python310Packages.layoutparser
- python310Packages.mkdocs-jupyter <https://gist.github.com/natsukium/3a9352ce03a7b18d71540f04dac80319>
- python310Packages.pdfplumber
- python310Packages.phik <https://gist.github.com/natsukium/6e6aec10c5d0a0386ba8c6a2fa3d6b70>
- python310Packages.rotary-embedding-torch
- python310Packages.tsfresh <https://gist.github.com/natsukium/91c1f650f766f7f7d78734d13ed09d0f>
- python310Packages.xarray-einstats
- python311Packages.bqplot
- python311Packages.bqscales <https://gist.github.com/natsukium/c0af1a8f53a53e79c749070e09bce575>
- python311Packages.einops <https://gist.github.com/natsukium/8349a319d0b68a41019913b0317bd22b>
- python311Packages.k-diffusion
- python311Packages.layoutparser
- python311Packages.mkdocs-jupyter <https://gist.github.com/natsukium/3ef5cc628361deb06020fcbb702a39d4>
- python311Packages.pdfplumber
- python311Packages.phik <https://gist.github.com/natsukium/c3771455bc4a505d2ed5961fe23034e2>
- python311Packages.rotary-embedding-torch
- python311Packages.tsfresh <https://gist.github.com/natsukium/361b1ad7130b901d7a782b1ae54a337e>
- python311Packages.xarray-einstats

  62 packages built successfully:

- jupyter
- jupyter-all
- nbqa
- python310Packages.ansible-kernel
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
