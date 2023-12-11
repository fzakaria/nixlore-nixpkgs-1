From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.jupyterlab: 4.0.6 -> 4.0.9
Date: Mon, 11 Dec 2023 10:15:45 +0000
Message-ID: <273503.c1849741276@nixpkgs.nixlore.dev>
In-Reply-To: <273503@nixpkgs.nixlore.dev>
References: <273503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273503#issuecomment-1849741276
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 273503` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  32 packages marked as broken and skipped:

- python310Packages.batchspawner
- python310Packages.batchspawner.dist
- python310Packages.dockerspawner
- python310Packages.dockerspawner.dist
- python310Packages.jupyter-contrib-nbextensions
- python310Packages.jupyter-contrib-nbextensions.dist
- python310Packages.jupyterhub
- python310Packages.jupyterhub-ldapauthenticator
- python310Packages.jupyterhub-ldapauthenticator.dist
- python310Packages.jupyterhub-systemdspawner
- python310Packages.jupyterhub-systemdspawner.dist
- python310Packages.jupyterhub-tmpauthenticator
- python310Packages.jupyterhub-tmpauthenticator.dist
- python310Packages.jupyterhub.dist
- python310Packages.oauthenticator
- python310Packages.oauthenticator.dist
- python311Packages.batchspawner
- python311Packages.batchspawner.dist
- python311Packages.dockerspawner
- python311Packages.dockerspawner.dist
- python311Packages.jupyter-contrib-nbextensions
- python311Packages.jupyter-contrib-nbextensions.dist
- python311Packages.jupyterhub
- python311Packages.jupyterhub-ldapauthenticator
- python311Packages.jupyterhub-ldapauthenticator.dist
- python311Packages.jupyterhub-systemdspawner
- python311Packages.jupyterhub-systemdspawner.dist
- python311Packages.jupyterhub-tmpauthenticator
- python311Packages.jupyterhub-tmpauthenticator.dist
- python311Packages.jupyterhub.dist
- python311Packages.oauthenticator
- python311Packages.oauthenticator.dist

  16 packages failed to build:

- python310Packages.einops
- python310Packages.einops.dist
- python310Packages.mkdocs-jupyter
- python310Packages.mkdocs-jupyter.dist
- python310Packages.tsfresh
- python310Packages.tsfresh.dist
- python310Packages.xarray-einstats
- python310Packages.xarray-einstats.dist
- python311Packages.einops
- python311Packages.einops.dist
- python311Packages.mkdocs-jupyter
- python311Packages.mkdocs-jupyter.dist
- python311Packages.tsfresh
- python311Packages.tsfresh.dist
- python311Packages.xarray-einstats
- python311Packages.xarray-einstats.dist

  106 packages built:

- ihaskell
- jupyter
- jupyter-all
- nbqa
- nbqa.dist
- python310Packages.ansible-kernel
- python310Packages.ansible-kernel.dist
- python310Packages.bqplot
- python310Packages.bqplot.dist
- python310Packages.bqscales
- python310Packages.bqscales.dist
- python310Packages.ipytablewidgets
- python310Packages.ipytablewidgets.dist
- python310Packages.jupyter
- python310Packages.jupyter-collaboration
- python310Packages.jupyter-collaboration.dist
- python310Packages.jupyter-contrib-core
- python310Packages.jupyter-contrib-core.dist
- python310Packages.jupyter-nbextensions-configurator
- python310Packages.jupyter-nbextensions-configurator.dist
- python310Packages.jupyter.dist
- python310Packages.jupyterlab
- python310Packages.jupyterlab-git
- python310Packages.jupyterlab-git.dist
- python310Packages.jupyterlab-lsp
- python310Packages.jupyterlab-lsp.dist
- python310Packages.jupyterlab.dist
- python310Packages.jupytext
- python310Packages.jupytext.dist
- python310Packages.nbdev
- python310Packages.nbdev.dist
- python310Packages.nbdime
- python310Packages.nbdime.dist
- python310Packages.nikola
- python310Packages.nikola.dist
- python310Packages.nix-kernel
- python310Packages.nix-kernel.dist
- python310Packages.notebook
- python310Packages.notebook.dist
- python310Packages.notedown
- python310Packages.notedown.dist
- python310Packages.phik
- python310Packages.phik.dist
- python310Packages.pydeck
- python310Packages.pydeck.dist
- python310Packages.pymoo
- python310Packages.pymoo.dist
- python310Packages.qgrid
- python310Packages.qgrid.dist
- python310Packages.streamlit
- python310Packages.streamlit.dist
- python310Packages.vector
- python310Packages.vector.dist
- python310Packages.vega
- python310Packages.vega.dist
- python311Packages.ansible-kernel
- python311Packages.ansible-kernel.dist
- python311Packages.bqplot
- python311Packages.bqplot.dist
- python311Packages.bqscales
- python311Packages.bqscales.dist
- python311Packages.ipytablewidgets
- python311Packages.ipytablewidgets.dist
- python311Packages.jupyter
- python311Packages.jupyter-collaboration
- python311Packages.jupyter-collaboration.dist
- python311Packages.jupyter-contrib-core
- python311Packages.jupyter-contrib-core.dist
- python311Packages.jupyter-nbextensions-configurator
- python311Packages.jupyter-nbextensions-configurator.dist
- python311Packages.jupyter.dist
- python311Packages.jupyterlab
- python311Packages.jupyterlab-git
- python311Packages.jupyterlab-git.dist
- python311Packages.jupyterlab-lsp
- python311Packages.jupyterlab-lsp.dist
- python311Packages.jupyterlab.dist
- python311Packages.jupytext
- python311Packages.jupytext.dist
- python311Packages.nbdev
- python311Packages.nbdev.dist
- python311Packages.nbdime
- python311Packages.nbdime.dist
- python311Packages.nikola
- python311Packages.nikola.dist
- python311Packages.nix-kernel
- python311Packages.nix-kernel.dist
- python311Packages.notebook
- python311Packages.notebook.dist
- python311Packages.notedown
- python311Packages.notedown.dist
- python311Packages.phik
- python311Packages.phik.dist
- python311Packages.pydeck
- python311Packages.pydeck.dist
- python311Packages.pymoo
- python311Packages.pymoo.dist
- python311Packages.qgrid
- python311Packages.qgrid.dist
- streamlit (python311Packages.streamlit)
- streamlit.dist (python311Packages.streamlit.dist)
- python311Packages.vector
- python311Packages.vector.dist
- python311Packages.vega
- python311Packages.vega.dist
- quarto
