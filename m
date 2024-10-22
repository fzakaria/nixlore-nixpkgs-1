From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.jupyter-console: clean and fix on darwin
Date: Tue, 22 Oct 2024 16:45:56 +0000
Message-ID: <350502.c2429773812@nixpkgs.nixlore.dev>
In-Reply-To: <350502@nixpkgs.nixlore.dev>
References: <350502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350502#issuecomment-2429773812
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 350502`

---
### `x86_64-linux`

  :fast_forward: 16 packages marked as broken and skipped:

- python311Packages.bambi
- python311Packages.bambi.dist
- python311Packages.distrax
- python311Packages.distrax.dist
- python311Packages.elegy
- python311Packages.elegy.dist
- python311Packages.mamba-ssm
- python311Packages.mamba-ssm.dist
- python311Packages.rlax
- python311Packages.rlax.dist
- python311Packages.treex
- python311Packages.treex.dist
- python312Packages.mamba-ssm
- python312Packages.mamba-ssm.dist
- tts
- tts.dist

  :x: 17 packages failed to build:

- aider-chat
- aider-chat.dist
- open-webui
- open-webui.dist
- python311Packages.bayesian-optimization
- python311Packages.bayesian-optimization.dist
- python311Packages.dalle-mini
- python311Packages.dalle-mini.dist
- python311Packages.encodec
- python311Packages.encodec.dist
- python311Packages.k-diffusion
- python311Packages.k-diffusion.dist
- python312Packages.bayesian-optimization
- python312Packages.bayesian-optimization.dist
- python312Packages.encodec
- python312Packages.encodec.dist
- vimPlugins.aider-nvim

  :white_check_mark: 84 packages built:

- ihaskell
- python311Packages.ansible-kernel
- python311Packages.ansible-kernel.dist
- python311Packages.arviz
- python311Packages.arviz.dist
- python311Packages.augmax
- python311Packages.augmax.dist
- python311Packages.compressai
- python311Packages.compressai.dist
- python311Packages.corner
- python311Packages.corner.dist
- python311Packages.dm-haiku
- python311Packages.dm-haiku.dist
- python311Packages.einops
- python311Packages.einops.dist
- python311Packages.evosax
- python311Packages.evosax.dist
- python311Packages.flax
- python311Packages.flax.dist
- python311Packages.flowmc
- python311Packages.flowmc.dist
- python311Packages.ilua
- python311Packages.ilua.dist
- python311Packages.jupyter
- python311Packages.jupyter-console
- python311Packages.jupyter-console.dist
- python311Packages.jupyter.dist
- python311Packages.pyannote-audio
- python311Packages.pyannote-audio.dist
- python311Packages.pydeck
- python311Packages.pydeck.dist
- python311Packages.pymc
- python311Packages.pymc.dist
- python311Packages.rotary-embedding-torch
- python311Packages.rotary-embedding-torch.dist
- python311Packages.skops
- python311Packages.skops.dist
- python311Packages.streamlit
- python311Packages.streamlit.dist
- python311Packages.vega
- python311Packages.vega.dist
- python311Packages.vqgan-jax
- python311Packages.vqgan-jax.dist
- python311Packages.xarray-einstats
- python311Packages.xarray-einstats.dist
- python312Packages.ansible-kernel
- python312Packages.ansible-kernel.dist
- python312Packages.arviz
- python312Packages.arviz.dist
- python312Packages.augmax
- python312Packages.augmax.dist
- python312Packages.compressai
- python312Packages.compressai.dist
- python312Packages.corner
- python312Packages.corner.dist
- python312Packages.einops
- python312Packages.einops.dist
- python312Packages.ilua
- python312Packages.ilua.dist
- python312Packages.jupyter
- python312Packages.jupyter-console
- python312Packages.jupyter-console.dist
- python312Packages.jupyter.dist
- python312Packages.pyannote-audio
- python312Packages.pyannote-audio.dist
- python312Packages.pydeck
- python312Packages.pydeck.dist
- python312Packages.rotary-embedding-torch
- python312Packages.rotary-embedding-torch.dist
- python312Packages.skops
- python312Packages.skops.dist
- streamlit (python312Packages.streamlit)
- streamlit.dist (python312Packages.streamlit.dist)
- python312Packages.vega
- python312Packages.vega.dist
- python312Packages.xarray-einstats
- python312Packages.xarray-einstats.dist
- quarto
- rstudio
- rstudio-server
- rstudioServerWrapper
- rstudioWrapper
- whisper-ctranslate2
- whisper-ctranslate2.dist

---
### `aarch64-linux`

  :fast_forward: 26 packages marked as broken and skipped:

- open-webui
- open-webui.dist
- python311Packages.bambi
- python311Packages.bambi.dist
- python311Packages.bayesian-optimization
- python311Packages.bayesian-optimization.dist
- python311Packages.distrax
- python311Packages.distrax.dist
- python311Packages.elegy
- python311Packages.elegy.dist
- python311Packages.mamba-ssm
- python311Packages.mamba-ssm.dist
- python311Packages.rlax
- python311Packages.rlax.dist
- python311Packages.treex
- python311Packages.treex.dist
- python312Packages.bayesian-optimization
- python312Packages.bayesian-optimization.dist
- python312Packages.mamba-ssm
- python312Packages.mamba-ssm.dist
- rstudio
- rstudio-server
- rstudioServerWrapper
- rstudioWrapper
- tts
- tts.dist

  :x: 7 packages failed to build:

- aider-chat
- aider-chat.dist
- python311Packages.dalle-mini
- python311Packages.dalle-mini.dist
- python311Packages.k-diffusion
- python311Packages.k-diffusion.dist
- vimPlugins.aider-nvim

  :white_check_mark: 84 packages built:

- ihaskell
- python311Packages.ansible-kernel
- python311Packages.ansible-kernel.dist
- python311Packages.arviz
- python311Packages.arviz.dist
- python311Packages.augmax
- python311Packages.augmax.dist
- python311Packages.compressai
- python311Packages.compressai.dist
- python311Packages.corner
- python311Packages.corner.dist
- python311Packages.dm-haiku
- python311Packages.dm-haiku.dist
- python311Packages.einops
- python311Packages.einops.dist
- python311Packages.encodec
- python311Packages.encodec.dist
- python311Packages.evosax
- python311Packages.evosax.dist
- python311Packages.flax
- python311Packages.flax.dist
- python311Packages.flowmc
- python311Packages.flowmc.dist
- python311Packages.ilua
- python311Packages.ilua.dist
- python311Packages.jupyter
- python311Packages.jupyter-console
- python311Packages.jupyter-console.dist
- python311Packages.jupyter.dist
- python311Packages.pyannote-audio
- python311Packages.pyannote-audio.dist
- python311Packages.pydeck
- python311Packages.pydeck.dist
- python311Packages.pymc
- python311Packages.pymc.dist
- python311Packages.rotary-embedding-torch
- python311Packages.rotary-embedding-torch.dist
- python311Packages.skops
- python311Packages.skops.dist
- python311Packages.streamlit
- python311Packages.streamlit.dist
- python311Packages.vega
- python311Packages.vega.dist
- python311Packages.vqgan-jax
- python311Packages.vqgan-jax.dist
- python311Packages.xarray-einstats
- python311Packages.xarray-einstats.dist
- python312Packages.ansible-kernel
- python312Packages.ansible-kernel.dist
- python312Packages.arviz
- python312Packages.arviz.dist
- python312Packages.augmax
- python312Packages.augmax.dist
- python312Packages.compressai
- python312Packages.compressai.dist
- python312Packages.corner
- python312Packages.corner.dist
- python312Packages.einops
- python312Packages.einops.dist
- python312Packages.encodec
- python312Packages.encodec.dist
- python312Packages.ilua
- python312Packages.ilua.dist
- python312Packages.jupyter
- python312Packages.jupyter-console
- python312Packages.jupyter-console.dist
- python312Packages.jupyter.dist
- python312Packages.pyannote-audio
- python312Packages.pyannote-audio.dist
- python312Packages.pydeck
- python312Packages.pydeck.dist
- python312Packages.rotary-embedding-torch
- python312Packages.rotary-embedding-torch.dist
- python312Packages.skops
- python312Packages.skops.dist
- streamlit (python312Packages.streamlit)
- streamlit.dist (python312Packages.streamlit.dist)
- python312Packages.vega
- python312Packages.vega.dist
- python312Packages.xarray-einstats
- python312Packages.xarray-einstats.dist
- quarto
- whisper-ctranslate2
- whisper-ctranslate2.dist

---
### `x86_64-darwin`

  :fast_forward: 12 packages marked as broken and skipped:

- open-webui
- open-webui.dist
- python311Packages.augmax
- python311Packages.augmax.dist
- python311Packages.bambi
- python311Packages.bambi.dist
- python311Packages.k-diffusion
- python311Packages.k-diffusion.dist
- python311Packages.pymc
- python311Packages.pymc.dist
- python312Packages.augmax
- python312Packages.augmax.dist

  :x: 4 packages failed to build:

- python311Packages.bayesian-optimization
- python311Packages.bayesian-optimization.dist
- python312Packages.bayesian-optimization
- python312Packages.bayesian-optimization.dist

  :white_check_mark: 60 packages built:

- aider-chat
- aider-chat.dist
- ihaskell
- python311Packages.ansible-kernel
- python311Packages.ansible-kernel.dist
- python311Packages.arviz
- python311Packages.arviz.dist
- python311Packages.compressai
- python311Packages.compressai.dist
- python311Packages.corner
- python311Packages.corner.dist
- python311Packages.einops
- python311Packages.einops.dist
- python311Packages.ilua
- python311Packages.ilua.dist
- python311Packages.jupyter
- python311Packages.jupyter-console
- python311Packages.jupyter-console.dist
- python311Packages.jupyter.dist
- python311Packages.pydeck
- python311Packages.pydeck.dist
- python311Packages.rotary-embedding-torch
- python311Packages.rotary-embedding-torch.dist
- python311Packages.skops
- python311Packages.skops.dist
- python311Packages.streamlit
- python311Packages.streamlit.dist
- python311Packages.vega
- python311Packages.vega.dist
- python311Packages.xarray-einstats
- python311Packages.xarray-einstats.dist
- python312Packages.ansible-kernel
- python312Packages.ansible-kernel.dist
- python312Packages.arviz
- python312Packages.arviz.dist
- python312Packages.compressai
- python312Packages.compressai.dist
- python312Packages.corner
- python312Packages.corner.dist
- python312Packages.einops
- python312Packages.einops.dist
- python312Packages.ilua
- python312Packages.ilua.dist
- python312Packages.jupyter
- python312Packages.jupyter-console
- python312Packages.jupyter-console.dist
- python312Packages.jupyter.dist
- python312Packages.pydeck
- python312Packages.pydeck.dist
- python312Packages.rotary-embedding-torch
- python312Packages.rotary-embedding-torch.dist
- python312Packages.skops
- python312Packages.skops.dist
- streamlit (python312Packages.streamlit)
- streamlit.dist (python312Packages.streamlit.dist)
- python312Packages.vega
- python312Packages.vega.dist
- python312Packages.xarray-einstats
- python312Packages.xarray-einstats.dist
- vimPlugins.aider-nvim

---
### `aarch64-darwin`

  :fast_forward: 28 packages marked as broken and skipped:

- python311Packages.bambi
- python311Packages.bambi.dist
- python311Packages.dalle-mini
- python311Packages.dalle-mini.dist
- python311Packages.distrax
- python311Packages.distrax.dist
- python311Packages.dm-haiku
- python311Packages.dm-haiku.dist
- python311Packages.elegy
- python311Packages.elegy.dist
- python311Packages.evosax
- python311Packages.evosax.dist
- python311Packages.flax
- python311Packages.flax.dist
- python311Packages.flowmc
- python311Packages.flowmc.dist
- python311Packages.k-diffusion
- python311Packages.k-diffusion.dist
- python311Packages.pymc
- python311Packages.pymc.dist
- python311Packages.rlax
- python311Packages.rlax.dist
- python311Packages.treex
- python311Packages.treex.dist
- python311Packages.vqgan-jax
- python311Packages.vqgan-jax.dist
- tts
- tts.dist

  :x: 6 packages failed to build:

- open-webui
- open-webui.dist
- python311Packages.bayesian-optimization
- python311Packages.bayesian-optimization.dist
- python312Packages.bayesian-optimization
- python312Packages.bayesian-optimization.dist

  :white_check_mark: 75 packages built:

- aider-chat
- aider-chat.dist
- ihaskell
- python311Packages.ansible-kernel
- python311Packages.ansible-kernel.dist
- python311Packages.arviz
- python311Packages.arviz.dist
- python311Packages.augmax
- python311Packages.augmax.dist
- python311Packages.compressai
- python311Packages.compressai.dist
- python311Packages.corner
- python311Packages.corner.dist
- python311Packages.einops
- python311Packages.einops.dist
- python311Packages.encodec
- python311Packages.encodec.dist
- python311Packages.ilua
- python311Packages.ilua.dist
- python311Packages.jupyter
- python311Packages.jupyter-console
- python311Packages.jupyter-console.dist
- python311Packages.jupyter.dist
- python311Packages.pyannote-audio
- python311Packages.pyannote-audio.dist
- python311Packages.pydeck
- python311Packages.pydeck.dist
- python311Packages.rotary-embedding-torch
- python311Packages.rotary-embedding-torch.dist
- python311Packages.skops
- python311Packages.skops.dist
- python311Packages.streamlit
- python311Packages.streamlit.dist
- python311Packages.vega
- python311Packages.vega.dist
- python311Packages.xarray-einstats
- python311Packages.xarray-einstats.dist
- python312Packages.ansible-kernel
- python312Packages.ansible-kernel.dist
- python312Packages.arviz
- python312Packages.arviz.dist
- python312Packages.augmax
- python312Packages.augmax.dist
- python312Packages.compressai
- python312Packages.compressai.dist
- python312Packages.corner
- python312Packages.corner.dist
- python312Packages.einops
- python312Packages.einops.dist
- python312Packages.encodec
- python312Packages.encodec.dist
- python312Packages.ilua
- python312Packages.ilua.dist
- python312Packages.jupyter
- python312Packages.jupyter-console
- python312Packages.jupyter-console.dist
- python312Packages.jupyter.dist
- python312Packages.pyannote-audio
- python312Packages.pyannote-audio.dist
- python312Packages.pydeck
- python312Packages.pydeck.dist
- python312Packages.rotary-embedding-torch
- python312Packages.rotary-embedding-torch.dist
- python312Packages.skops
- python312Packages.skops.dist
- streamlit (python312Packages.streamlit)
- streamlit.dist (python312Packages.streamlit.dist)
- python312Packages.vega
- python312Packages.vega.dist
- python312Packages.xarray-einstats
- python312Packages.xarray-einstats.dist
- quarto
- vimPlugins.aider-nvim
- whisper-ctranslate2
- whisper-ctranslate2.dist
