From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.orbax-checkpoint: add back missing dependency importlib-resources
Date: Mon, 30 Dec 2024 01:38:15 +0000
Message-ID: <369271.c2564940093@nixpkgs.nixlore.dev>
In-Reply-To: <369271@nixpkgs.nixlore.dev>
References: <369271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369271#issuecomment-2564940093
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 369271`

---
### `x86_64-linux`

  :fast_forward: 12 packages marked as broken and skipped:

- python312Packages.dalle-mini
- python312Packages.dalle-mini.dist
- python312Packages.elegy
- python312Packages.elegy.dist
- python312Packages.pettingzoo
- python312Packages.pettingzoo.dist
- python312Packages.shimmy
- python312Packages.shimmy.dist
- python312Packages.skrl
- python312Packages.skrl.dist
- python312Packages.treex
- python312Packages.treex.dist

  :x: 22 packages failed to build:

- minari (python312Packages.minari)
- minari.dist (python312Packages.minari.dist)
- python312Packages.arviz
- python312Packages.arviz.dist
- python312Packages.bambi
- python312Packages.bambi.dist
- python312Packages.corner
- python312Packages.corner.dist
- python312Packages.flowmc
- python312Packages.flowmc.dist
- python312Packages.numpyro
- python312Packages.numpyro.dist
- python312Packages.nutpie
- python312Packages.nutpie.dist
- python312Packages.pymc
- python312Packages.pymc.dist
- python312Packages.stable-baselines3
- python312Packages.stable-baselines3.dist
- python312Packages.torchrl
- python312Packages.torchrl.dist
- python313Packages.orbax-checkpoint
- python313Packages.orbax-checkpoint.dist

  :white_check_mark: 12 packages built:

- python312Packages.ale-py
- python312Packages.ale-py.dist
- python312Packages.evosax
- python312Packages.evosax.dist
- python312Packages.flax
- python312Packages.flax.dist
- python312Packages.gymnasium
- python312Packages.gymnasium.dist
- python312Packages.orbax-checkpoint
- python312Packages.orbax-checkpoint.dist
- python312Packages.vqgan-jax
- python312Packages.vqgan-jax.dist

---
### `aarch64-linux`

  :fast_forward: 12 packages marked as broken and skipped:

- python312Packages.dalle-mini
- python312Packages.dalle-mini.dist
- python312Packages.elegy
- python312Packages.elegy.dist
- python312Packages.pettingzoo
- python312Packages.pettingzoo.dist
- python312Packages.shimmy
- python312Packages.shimmy.dist
- python312Packages.skrl
- python312Packages.skrl.dist
- python312Packages.treex
- python312Packages.treex.dist

  :x: 18 packages failed to build:

- python312Packages.arviz
- python312Packages.arviz.dist
- python312Packages.bambi
- python312Packages.bambi.dist
- python312Packages.corner
- python312Packages.corner.dist
- python312Packages.flowmc
- python312Packages.flowmc.dist
- python312Packages.numpyro
- python312Packages.numpyro.dist
- python312Packages.nutpie
- python312Packages.nutpie.dist
- python312Packages.pymc
- python312Packages.pymc.dist
- python312Packages.stable-baselines3
- python312Packages.stable-baselines3.dist
- python313Packages.orbax-checkpoint
- python313Packages.orbax-checkpoint.dist

  :white_check_mark: 16 packages built:

- minari (python312Packages.minari)
- minari.dist (python312Packages.minari.dist)
- python312Packages.ale-py
- python312Packages.ale-py.dist
- python312Packages.evosax
- python312Packages.evosax.dist
- python312Packages.flax
- python312Packages.flax.dist
- python312Packages.gymnasium
- python312Packages.gymnasium.dist
- python312Packages.orbax-checkpoint
- python312Packages.orbax-checkpoint.dist
- python312Packages.torchrl
- python312Packages.torchrl.dist
- python312Packages.vqgan-jax
- python312Packages.vqgan-jax.dist

---
### `x86_64-darwin`

---
### `aarch64-darwin`

  :fast_forward: 6 packages marked as broken and skipped:

- python312Packages.dalle-mini
- python312Packages.dalle-mini.dist
- python312Packages.elegy
- python312Packages.elegy.dist
- python312Packages.treex
- python312Packages.treex.dist

  :x: 14 packages failed to build:

- python312Packages.bambi
- python312Packages.bambi.dist
- python312Packages.evosax
- python312Packages.evosax.dist
- python312Packages.flax
- python312Packages.flax.dist
- python312Packages.flowmc
- python312Packages.flowmc.dist
- python312Packages.numpyro
- python312Packages.numpyro.dist
- python312Packages.vqgan-jax
- python312Packages.vqgan-jax.dist
- python313Packages.orbax-checkpoint
- python313Packages.orbax-checkpoint.dist

  :white_check_mark: 2 packages built:

- python312Packages.orbax-checkpoint
- python312Packages.orbax-checkpoint.dist
