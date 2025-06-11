From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [python3Packages.]mujoco: 3.3.2 -> 3.3.3
Date: Wed, 11 Jun 2025 23:41:28 +0000
Message-ID: <415961.c2964554169@nixpkgs.nixlore.dev>
In-Reply-To: <415961@nixpkgs.nixlore.dev>
References: <415961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415961#issuecomment-2964554169
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 415961`
Commit: `defc9ac6e6d923234115826ea699da719b3b03aa`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python312Packages.brax
- python312Packages.brax.dist

  :white_check_mark: 31 packages built:

- minari (python312Packages.minari)
- minari.dist (python312Packages.minari.dist)
- mujoco
- python312Packages.ale-py
- python312Packages.ale-py.dist
- python312Packages.dm-control
- python312Packages.dm-control.dist
- python312Packages.gymnasium
- python312Packages.gymnasium.dist
- python312Packages.mujoco
- python312Packages.mujoco-mjx
- python312Packages.mujoco-mjx.dist
- python312Packages.mujoco.dist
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
- python313Packages.dm-control
- python313Packages.dm-control.dist
- python313Packages.mujoco
- python313Packages.mujoco-mjx
- python313Packages.mujoco-mjx.dist
- python313Packages.mujoco.dist

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python312Packages.brax
- python312Packages.brax.dist

  :white_check_mark: 31 packages built:

- minari (python312Packages.minari)
- minari.dist (python312Packages.minari.dist)
- mujoco
- python312Packages.ale-py
- python312Packages.ale-py.dist
- python312Packages.dm-control
- python312Packages.dm-control.dist
- python312Packages.gymnasium
- python312Packages.gymnasium.dist
- python312Packages.mujoco
- python312Packages.mujoco-mjx
- python312Packages.mujoco-mjx.dist
- python312Packages.mujoco.dist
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
- python313Packages.dm-control
- python313Packages.dm-control.dist
- python313Packages.mujoco
- python313Packages.mujoco-mjx
- python313Packages.mujoco-mjx.dist
- python313Packages.mujoco.dist

---

Error logs: `x86_64-linux`

python312Packages.brax
<pre>brax/io/json_test.py::JsonTest::test_dumps
  /nix/store/2qfwxvhrapjhzza19gwqpmilhm44wgig-python3.12-jax-0.6.1/lib/python3.12/site-packages/jax/_src/interpreters/xla.py:119: RuntimeWarning: overflow encountered in cast
    return np.asarray(x, dtypes.canonicalize_dtype(x.dtype))

brax/v1/tests/colliders_test.py: 6 warnings
brax/v1/tests/physics_test.py: 127 warnings
brax/v1/tests/env_test.py: 1 warning
  /build/source/brax/v1/physics/base.py:197: UserWarning: dynamics_mode either not specified or not recognized, defaulting to "pbd".  If you wish to preserve legacy behavior used in previous versions of Brax, set dynamics_mode="legacy_spring".
    warnings.warn(

brax/training/agents/ars/train_test.py::ARSTest::testModelEncoding0
  /nix/store/2qfwxvhrapjhzza19gwqpmilhm44wgig-python3.12-jax-0.6.1/lib/python3.12/site-packages/jax/_src/numpy/reductions.py:1250: DeprecationWarning: jnp.std: where must be None or a boolean array; got dtype=int32.
    where = check_where("std", where)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED brax/mjx/perf_test.py::PerfTest::test_pipeline_ant - TypeError: Data.__init__() got an unexpected keyword argument 'contact'
FAILED brax/mjx/pipeline_test.py::PipelineTest::test_pendulum - TypeError: Data.__init__() got an unexpected keyword argument 'contact'
FAILED brax/mjx/pipeline_test.py::PipelineTest::test_pipeline_init_with_ctrl - TypeError: Data.__init__() got an unexpected keyword argument 'contact'
=========== 3 failed, 894 passed, 411 warnings in 860.93s (0:14:20) ============</pre>

---

Error logs: `aarch64-linux`

python312Packages.brax
<pre>
brax/v1/experimental/composer/tests/composer_test.py::ComposerTest::testEnvCreation0
brax/v1/experimental/composer/tests/composer_test.py::ComposerTest::testMultiAgentEnvCreation0
brax/v1/experimental/composer/tests/composer_test.py::ComposerTest::testMultiAgentEnvCreation1
brax/v1/experimental/composer/tests/composer_test.py::ComposerTest::testEnvCreation1
brax/v1/experimental/composer/tests/composer_test.py::ComposerTest::testEnvCreation2
  /build/source/brax/v1/experimental/composer/composer.py:178: UserWarning: Explicitly requested dtype float requested in array is not available, and will be truncated to dtype float32. To enable more dtypes, set the jax_enable_x64 configuration option or the JAX_ENABLE_X64 shell environment variable. See https://github.com/jax-ml/jax#current-gotchas for more.
    new_v['quat'] = jnp.array(

brax/contact_test.py::ConvexTest::test_convex_convex
brax/io/json_test.py::JsonTest::test_dumps
  /nix/store/l6h5x41dfhqwr35z1ip2602s6k7z0ddq-python3.12-jax-0.6.1/lib/python3.12/site-packages/jax/_src/interpreters/xla.py:119: RuntimeWarning: overflow encountered in cast
    return np.asarray(x, dtypes.canonicalize_dtype(x.dtype))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED brax/mjx/perf_test.py::PerfTest::test_pipeline_ant - TypeError: Data.__init__() got an unexpected keyword argument 'contact'
FAILED brax/mjx/pipeline_test.py::PipelineTest::test_pendulum - TypeError: Data.__init__() got an unexpected keyword argument 'contact'
FAILED brax/mjx/pipeline_test.py::PipelineTest::test_pipeline_init_with_ctrl - TypeError: Data.__init__() got an unexpected keyword argument 'contact'
=========== 3 failed, 891 passed, 496 warnings in 226.65s (0:03:46) ============</pre>
