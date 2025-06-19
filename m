From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.orbax-checkpoint: 0.11.15 -> 0.11.16
Date: Thu, 19 Jun 2025 13:49:08 +0000
Message-ID: <418081.c2988176527@nixpkgs.nixlore.dev>
In-Reply-To: <418081@nixpkgs.nixlore.dev>
References: <418081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418081#issuecomment-2988176527
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 418081`
Commit: `fe3e7c9efd64810ec1a29d475ea9984b51f1a204`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- python312Packages.bambi
- python312Packages.bambi.dist
- python312Packages.nutpie
- python312Packages.nutpie.dist
- python312Packages.pymc
- python312Packages.pymc.dist

  :white_check_mark: 48 packages built:

- python312Packages.ale-py
- python312Packages.ale-py.dist
- python312Packages.arviz
- python312Packages.arviz.dist
- python312Packages.brax
- python312Packages.brax.dist
- python312Packages.corner
- python312Packages.corner.dist
- python312Packages.dalle-mini
- python312Packages.dalle-mini.dist
- python312Packages.evosax
- python312Packages.evosax.dist
- python312Packages.flax
- python312Packages.flax.dist
- python312Packages.flowjax
- python312Packages.flowjax.dist
- python312Packages.gymnasium
- python312Packages.gymnasium.dist
- python312Packages.minari
- python312Packages.minari.dist
- python312Packages.numpyro
- python312Packages.numpyro.dist
- python312Packages.orbax-checkpoint
- python312Packages.orbax-checkpoint.dist
- python312Packages.pettingzoo
- python312Packages.pettingzoo.dist
- python312Packages.shimmy
- python312Packages.shimmy.dist
- python312Packages.skrl
- python312Packages.skrl.dist
- python312Packages.stable-baselines3
- python312Packages.stable-baselines3.dist
- python312Packages.tianshou
- python312Packages.tianshou.dist
- python312Packages.torchrl
- python312Packages.torchrl.dist
- python312Packages.tyro
- python312Packages.tyro.dist
- python312Packages.unsloth
- python312Packages.unsloth-zoo
- python312Packages.unsloth-zoo.dist
- python312Packages.unsloth.dist
- python312Packages.vqgan-jax
- python312Packages.vqgan-jax.dist
- python312Packages.waymax
- python312Packages.waymax.dist
- python313Packages.orbax-checkpoint
- python313Packages.orbax-checkpoint.dist

---
### `aarch64-linux`

  :x: 6 packages failed to build:

- python312Packages.bambi
- python312Packages.bambi.dist
- python312Packages.nutpie
- python312Packages.nutpie.dist
- python312Packages.pymc
- python312Packages.pymc.dist

  :white_check_mark: 48 packages built:

- python312Packages.ale-py
- python312Packages.ale-py.dist
- python312Packages.arviz
- python312Packages.arviz.dist
- python312Packages.brax
- python312Packages.brax.dist
- python312Packages.corner
- python312Packages.corner.dist
- python312Packages.dalle-mini
- python312Packages.dalle-mini.dist
- python312Packages.evosax
- python312Packages.evosax.dist
- python312Packages.flax
- python312Packages.flax.dist
- python312Packages.flowjax
- python312Packages.flowjax.dist
- python312Packages.gymnasium
- python312Packages.gymnasium.dist
- python312Packages.minari
- python312Packages.minari.dist
- python312Packages.numpyro
- python312Packages.numpyro.dist
- python312Packages.orbax-checkpoint
- python312Packages.orbax-checkpoint.dist
- python312Packages.pettingzoo
- python312Packages.pettingzoo.dist
- python312Packages.shimmy
- python312Packages.shimmy.dist
- python312Packages.skrl
- python312Packages.skrl.dist
- python312Packages.stable-baselines3
- python312Packages.stable-baselines3.dist
- python312Packages.tianshou
- python312Packages.tianshou.dist
- python312Packages.torchrl
- python312Packages.torchrl.dist
- python312Packages.tyro
- python312Packages.tyro.dist
- python312Packages.unsloth
- python312Packages.unsloth-zoo
- python312Packages.unsloth-zoo.dist
- python312Packages.unsloth.dist
- python312Packages.vqgan-jax
- python312Packages.vqgan-jax.dist
- python312Packages.waymax
- python312Packages.waymax.dist
- python313Packages.orbax-checkpoint
- python313Packages.orbax-checkpoint.dist

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- python312Packages.bambi
- python312Packages.bambi.dist
- python312Packages.dalle-mini
- python312Packages.dalle-mini.dist

  :white_check_mark: 20 packages built:

- python312Packages.evosax
- python312Packages.evosax.dist
- python312Packages.flax
- python312Packages.flax.dist
- python312Packages.flowjax
- python312Packages.flowjax.dist
- python312Packages.numpyro
- python312Packages.numpyro.dist
- python312Packages.nutpie
- python312Packages.nutpie.dist
- python312Packages.orbax-checkpoint
- python312Packages.orbax-checkpoint.dist
- python312Packages.tyro
- python312Packages.tyro.dist
- python312Packages.vqgan-jax
- python312Packages.vqgan-jax.dist
- python312Packages.waymax
- python312Packages.waymax.dist
- python313Packages.orbax-checkpoint
- python313Packages.orbax-checkpoint.dist

---

Error logs: `aarch64-darwin`

python312Packages.bambi
<pre>    def L_op(self, inputs, outputs, gout):
        (x,) = inputs
        (gz,) = gout
        if gz.type in complex_types:
            raise NotImplementedError()
        if outputs[0].type in discrete_types:
            if x.type in discrete_types:
                return [x.zeros_like(dtype=config.floatX)]
            else:
                return [x.zeros_like()]

>       return (gz / (np.array(1, dtype=x.type) + sqr(x)),)
E       ValueError: dtype attribute is not a valid dtype instance

/nix/store/a97wrkd4x2m452gzgmzpr4xvnqnjsl0j-python3.12-pytensor-2.31.3/lib/python3.12/site-packages/pytensor/scalar/basic.py:3633: ValueError
------------------------------ Captured log call -------------------------------
WARNING  pymc.sampling.mcmc:mcmc.py:787 Only 50 samples per chain. Reliable r-hat and ESS diagnostics require longer chains for accurate estimate.
=========================== short test summary info ============================
FAILED tests/test_models.py::TestVonMises::test_vonmises_regression - ValueError: dtype attribute is not a valid dtype instance
===== 1 failed, 140 passed, 1 skipped, 116 deselected in 989.21s (0:16:29) =====</pre>
