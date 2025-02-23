From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.dm-tree: ensure that tree._tree can be imported
Date: Sun, 23 Feb 2025 13:13:41 +0000
Message-ID: <384477.c2676854015@nixpkgs.nixlore.dev>
In-Reply-To: <384477@nixpkgs.nixlore.dev>
References: <384477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384477#issuecomment-2676854015
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 384477`

---
### `x86_64-linux`

  :fast_forward: 14 packages marked as broken and skipped:

- python312Packages.elegy
- python312Packages.elegy.dist
- python312Packages.objax
- python312Packages.objax.dist
- python312Packages.pettingzoo
- python312Packages.pettingzoo.dist
- python312Packages.shimmy
- python312Packages.shimmy.dist
- python312Packages.tf2onnx
- python312Packages.tf2onnx.dist
- python312Packages.torchrl
- python312Packages.torchrl.dist
- python312Packages.treex
- python312Packages.treex.dist

  :x: 2 packages failed to build:

- python312Packages.rlax
- python312Packages.rlax.dist

  :white_check_mark: 87 packages built:

- minari (python312Packages.minari)
- minari.dist (python312Packages.minari.dist)
- python312Packages.ale-py
- python312Packages.ale-py.dist
- python312Packages.arviz
- python312Packages.arviz.dist
- python312Packages.bambi
- python312Packages.bambi.dist
- python312Packages.blackjax
- python312Packages.blackjax.dist
- python312Packages.bsuite
- python312Packages.bsuite.dist
- python312Packages.chex
- python312Packages.chex.dist
- python312Packages.cleanlab
- python312Packages.cleanlab.dist
- python312Packages.corner
- python312Packages.corner.dist
- python312Packages.dalle-mini
- python312Packages.dalle-mini.dist
- python312Packages.deepface
- python312Packages.deepface.dist
- python312Packages.distrax
- python312Packages.distrax.dist
- python312Packages.dm-control
- python312Packages.dm-control.dist
- python312Packages.dm-env
- python312Packages.dm-env.dist
- python312Packages.dm-tree
- python312Packages.dm-tree.dist
- python312Packages.edward
- python312Packages.edward.dist
- python312Packages.equinox
- python312Packages.equinox.dist
- python312Packages.evosax
- python312Packages.evosax.dist
- python312Packages.flax
- python312Packages.flax.dist
- python312Packages.flowmc
- python312Packages.flowmc.dist
- python312Packages.gymnasium
- python312Packages.gymnasium.dist
- python312Packages.jaxopt
- python312Packages.jaxopt.dist
- python312Packages.keras
- python312Packages.keras.dist
- python312Packages.lineax
- python312Packages.lineax.dist
- python312Packages.mhcflurry
- python312Packages.mhcflurry.dist
- python312Packages.mtcnn
- python312Packages.mtcnn.dist
- python312Packages.numpyro
- python312Packages.numpyro.dist
- python312Packages.nutpie
- python312Packages.nutpie.dist
- python312Packages.optax
- python312Packages.optax.dist
- python312Packages.optax.testsout
- python312Packages.optimistix
- python312Packages.optimistix.dist
- python312Packages.orbax-checkpoint
- python312Packages.orbax-checkpoint.dist
- python312Packages.oryx
- python312Packages.oryx.dist
- python312Packages.pymc
- python312Packages.pymc.dist
- python312Packages.pytensor
- python312Packages.pytensor.dist
- python312Packages.retinaface
- python312Packages.retinaface.dist
- python312Packages.skrl
- python312Packages.skrl.dist
- python312Packages.stable-baselines3
- python312Packages.stable-baselines3.dist
- python312Packages.tensorflow-probability
- python312Packages.tensorflow-probability.dist
- python312Packages.vqgan-jax
- python312Packages.vqgan-jax.dist
- python313Packages.bsuite
- python313Packages.bsuite.dist
- python313Packages.dm-control
- python313Packages.dm-control.dist
- python313Packages.dm-env
- python313Packages.dm-env.dist
- python313Packages.dm-tree
- python313Packages.dm-tree.dist

---
### `aarch64-linux`

  :fast_forward: 14 packages marked as broken and skipped:

- python312Packages.elegy
- python312Packages.elegy.dist
- python312Packages.objax
- python312Packages.objax.dist
- python312Packages.pettingzoo
- python312Packages.pettingzoo.dist
- python312Packages.shimmy
- python312Packages.shimmy.dist
- python312Packages.tf2onnx
- python312Packages.tf2onnx.dist
- python312Packages.torchrl
- python312Packages.torchrl.dist
- python312Packages.treex
- python312Packages.treex.dist

  :x: 2 packages failed to build:

- python312Packages.rlax
- python312Packages.rlax.dist

  :white_check_mark: 87 packages built:

- minari (python312Packages.minari)
- minari.dist (python312Packages.minari.dist)
- python312Packages.ale-py
- python312Packages.ale-py.dist
- python312Packages.arviz
- python312Packages.arviz.dist
- python312Packages.bambi
- python312Packages.bambi.dist
- python312Packages.blackjax
- python312Packages.blackjax.dist
- python312Packages.bsuite
- python312Packages.bsuite.dist
- python312Packages.chex
- python312Packages.chex.dist
- python312Packages.cleanlab
- python312Packages.cleanlab.dist
- python312Packages.corner
- python312Packages.corner.dist
- python312Packages.dalle-mini
- python312Packages.dalle-mini.dist
- python312Packages.deepface
- python312Packages.deepface.dist
- python312Packages.distrax
- python312Packages.distrax.dist
- python312Packages.dm-control
- python312Packages.dm-control.dist
- python312Packages.dm-env
- python312Packages.dm-env.dist
- python312Packages.dm-tree
- python312Packages.dm-tree.dist
- python312Packages.edward
- python312Packages.edward.dist
- python312Packages.equinox
- python312Packages.equinox.dist
- python312Packages.evosax
- python312Packages.evosax.dist
- python312Packages.flax
- python312Packages.flax.dist
- python312Packages.flowmc
- python312Packages.flowmc.dist
- python312Packages.gymnasium
- python312Packages.gymnasium.dist
- python312Packages.jaxopt
- python312Packages.jaxopt.dist
- python312Packages.keras
- python312Packages.keras.dist
- python312Packages.lineax
- python312Packages.lineax.dist
- python312Packages.mhcflurry
- python312Packages.mhcflurry.dist
- python312Packages.mtcnn
- python312Packages.mtcnn.dist
- python312Packages.numpyro
- python312Packages.numpyro.dist
- python312Packages.nutpie
- python312Packages.nutpie.dist
- python312Packages.optax
- python312Packages.optax.dist
- python312Packages.optax.testsout
- python312Packages.optimistix
- python312Packages.optimistix.dist
- python312Packages.orbax-checkpoint
- python312Packages.orbax-checkpoint.dist
- python312Packages.oryx
- python312Packages.oryx.dist
- python312Packages.pymc
- python312Packages.pymc.dist
- python312Packages.pytensor
- python312Packages.pytensor.dist
- python312Packages.retinaface
- python312Packages.retinaface.dist
- python312Packages.skrl
- python312Packages.skrl.dist
- python312Packages.stable-baselines3
- python312Packages.stable-baselines3.dist
- python312Packages.tensorflow-probability
- python312Packages.tensorflow-probability.dist
- python312Packages.vqgan-jax
- python312Packages.vqgan-jax.dist
- python313Packages.bsuite
- python313Packages.bsuite.dist
- python313Packages.dm-control
- python313Packages.dm-control.dist
- python313Packages.dm-env
- python313Packages.dm-env.dist
- python313Packages.dm-tree
- python313Packages.dm-tree.dist

---
### `x86_64-darwin`

  :fast_forward: 4 packages marked as broken and skipped:

- python312Packages.dm-control
- python312Packages.dm-control.dist
- python313Packages.dm-control
- python313Packages.dm-control.dist

  :white_check_mark: 12 packages built:

- python312Packages.bsuite
- python312Packages.bsuite.dist
- python312Packages.dm-env
- python312Packages.dm-env.dist
- python312Packages.dm-tree
- python312Packages.dm-tree.dist
- python313Packages.bsuite
- python313Packages.bsuite.dist
- python313Packages.dm-env
- python313Packages.dm-env.dist
- python313Packages.dm-tree
- python313Packages.dm-tree.dist

---
### `aarch64-darwin`

  :fast_forward: 14 packages marked as broken and skipped:

- python312Packages.cleanlab
- python312Packages.cleanlab.dist
- python312Packages.dm-control
- python312Packages.dm-control.dist
- python312Packages.elegy
- python312Packages.elegy.dist
- python312Packages.objax
- python312Packages.objax.dist
- python312Packages.tf2onnx
- python312Packages.tf2onnx.dist
- python312Packages.treex
- python312Packages.treex.dist
- python313Packages.dm-control
- python313Packages.dm-control.dist

  :white_check_mark: 65 packages built:

- python312Packages.bambi
- python312Packages.bambi.dist
- python312Packages.blackjax
- python312Packages.blackjax.dist
- python312Packages.bsuite
- python312Packages.bsuite.dist
- python312Packages.chex
- python312Packages.chex.dist
- python312Packages.dalle-mini
- python312Packages.dalle-mini.dist
- python312Packages.deepface
- python312Packages.deepface.dist
- python312Packages.dm-env
- python312Packages.dm-env.dist
- python312Packages.dm-tree
- python312Packages.dm-tree.dist
- python312Packages.edward
- python312Packages.edward.dist
- python312Packages.equinox
- python312Packages.equinox.dist
- python312Packages.evosax
- python312Packages.evosax.dist
- python312Packages.flax
- python312Packages.flax.dist
- python312Packages.flowmc
- python312Packages.flowmc.dist
- python312Packages.jaxopt
- python312Packages.jaxopt.dist
- python312Packages.keras
- python312Packages.keras.dist
- python312Packages.lineax
- python312Packages.lineax.dist
- python312Packages.mhcflurry
- python312Packages.mhcflurry.dist
- python312Packages.mtcnn
- python312Packages.mtcnn.dist
- python312Packages.numpyro
- python312Packages.numpyro.dist
- python312Packages.nutpie
- python312Packages.nutpie.dist
- python312Packages.optax
- python312Packages.optax.dist
- python312Packages.optax.testsout
- python312Packages.optimistix
- python312Packages.optimistix.dist
- python312Packages.orbax-checkpoint
- python312Packages.orbax-checkpoint.dist
- python312Packages.oryx
- python312Packages.oryx.dist
- python312Packages.pymc
- python312Packages.pymc.dist
- python312Packages.pytensor
- python312Packages.pytensor.dist
- python312Packages.retinaface
- python312Packages.retinaface.dist
- python312Packages.tensorflow-probability
- python312Packages.tensorflow-probability.dist
- python312Packages.vqgan-jax
- python312Packages.vqgan-jax.dist
- python313Packages.bsuite
- python313Packages.bsuite.dist
- python313Packages.dm-env
- python313Packages.dm-env.dist
- python313Packages.dm-tree
- python313Packages.dm-tree.dist
