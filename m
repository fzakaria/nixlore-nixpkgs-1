From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jax[lib]: 0.6.1 -> 0.6.2
Date: Wed, 18 Jun 2025 14:23:19 +0000
Message-ID: <417745.c2984430251@nixpkgs.nixlore.dev>
In-Reply-To: <417745@nixpkgs.nixlore.dev>
References: <417745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417745#issuecomment-2984430251
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 417745`
Commit: `ed7d866eeb1ad31d2665cad6f09f9ade5edcf89a`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- minari
- minari.dist

  :x: 26 packages failed to build:

- python312Packages.bambi
- python312Packages.bambi.dist
- python312Packages.cleanlab
- python312Packages.cleanlab.dist
- python312Packages.dm-sonnet
- python312Packages.dm-sonnet.dist
- python312Packages.nutpie
- python312Packages.nutpie.dist
- python312Packages.pettingzoo
- python312Packages.pettingzoo.dist
- python312Packages.pymanopt
- python312Packages.pymanopt.dist
- python312Packages.pymc
- python312Packages.pymc.dist
- python312Packages.pytensor
- python312Packages.pytensor.dist
- python312Packages.shimmy
- python312Packages.shimmy.dist
- python312Packages.tensorflow-datasets
- python312Packages.tensorflow-datasets.dist
- python312Packages.tianshou
- python312Packages.tianshou.dist
- python312Packages.torchrl
- python312Packages.torchrl.dist
- python313Packages.array-api-compat
- python313Packages.array-api-compat.dist

  :white_check_mark: 138 packages built:

- exo
- exo.dist
- python312Packages.ale-py
- python312Packages.ale-py.dist
- python312Packages.array-api-compat
- python312Packages.array-api-compat.dist
- python312Packages.arviz
- python312Packages.arviz.dist
- python312Packages.augmax
- python312Packages.augmax.dist
- python312Packages.blackjax
- python312Packages.blackjax.dist
- python312Packages.brax
- python312Packages.brax.dist
- python312Packages.chex
- python312Packages.chex.dist
- python312Packages.corner
- python312Packages.corner.dist
- python312Packages.dalle-mini
- python312Packages.dalle-mini.dist
- python312Packages.deepface
- python312Packages.deepface.dist
- python312Packages.distrax
- python312Packages.distrax.dist
- python312Packages.dm-haiku
- python312Packages.dm-haiku.dist
- python312Packages.edward
- python312Packages.edward.dist
- python312Packages.equinox
- python312Packages.equinox.dist
- python312Packages.evosax
- python312Packages.evosax.dist
- python312Packages.flax
- python312Packages.flax.dist
- python312Packages.flowjax
- python312Packages.flowjax.dist
- python312Packages.flowmc
- python312Packages.flowmc.dist
- python312Packages.gymnasium
- python312Packages.gymnasium.dist
- python312Packages.jax
- python312Packages.jax-cuda12-pjrt
- python312Packages.jax-cuda12-plugin
- python312Packages.jax.dist
- python312Packages.jaxlib (python312Packages.jaxlib-bin)
- python312Packages.jaxlib.dist (python312Packages.jaxlib-bin.dist)
- python312Packages.jaxopt
- python312Packages.jaxopt.dist
- python312Packages.jmp
- python312Packages.jmp.dist
- python312Packages.keras
- python312Packages.keras.dist
- python312Packages.lineax
- python312Packages.lineax.dist
- python312Packages.mhcflurry
- python312Packages.mhcflurry.dist
- python312Packages.minari
- python312Packages.minari.dist
- python312Packages.mtcnn
- python312Packages.mtcnn.dist
- python312Packages.mujoco-mjx
- python312Packages.mujoco-mjx.dist
- python312Packages.nifty8
- python312Packages.nifty8.dist
- python312Packages.numpyro
- python312Packages.numpyro.dist
- python312Packages.optax
- python312Packages.optax.dist
- python312Packages.optax.testsout
- python312Packages.optimistix
- python312Packages.optimistix.dist
- python312Packages.orbax-checkpoint
- python312Packages.orbax-checkpoint.dist
- python312Packages.paramax
- python312Packages.paramax.dist
- python312Packages.retinaface
- python312Packages.retinaface.dist
- python312Packages.rlax
- python312Packages.rlax.dist
- python312Packages.skrl
- python312Packages.skrl.dist
- python312Packages.stable-baselines3
- python312Packages.stable-baselines3.dist
- python312Packages.tensorflow-probability
- python312Packages.tensorflow-probability.dist
- python312Packages.tinygrad
- python312Packages.tinygrad.dist
- python312Packages.treescope
- python312Packages.treescope.dist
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
- python313Packages.augmax
- python313Packages.augmax.dist
- python313Packages.blackjax
- python313Packages.blackjax.dist
- python313Packages.chex
- python313Packages.chex.dist
- python313Packages.equinox
- python313Packages.equinox.dist
- python313Packages.flowmc
- python313Packages.flowmc.dist
- python313Packages.jax
- python313Packages.jax-cuda12-pjrt
- python313Packages.jax-cuda12-plugin
- python313Packages.jax.dist
- python313Packages.jaxlib (python313Packages.jaxlib-bin)
- python313Packages.jaxlib.dist (python313Packages.jaxlib-bin.dist)
- python313Packages.jaxopt
- python313Packages.jaxopt.dist
- python313Packages.jmp
- python313Packages.jmp.dist
- python313Packages.lineax
- python313Packages.lineax.dist
- python313Packages.mujoco-mjx
- python313Packages.mujoco-mjx.dist
- python313Packages.nifty8
- python313Packages.nifty8.dist
- python313Packages.optax
- python313Packages.optax.dist
- python313Packages.optax.testsout
- python313Packages.optimistix
- python313Packages.optimistix.dist
- python313Packages.orbax-checkpoint
- python313Packages.orbax-checkpoint.dist
- python313Packages.paramax
- python313Packages.paramax.dist
- python313Packages.tinygrad
- python313Packages.tinygrad.dist
- python313Packages.treescope
- python313Packages.treescope.dist

---
### `aarch64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- minari
- minari.dist

  :x: 24 packages failed to build:

- python312Packages.bambi
- python312Packages.bambi.dist
- python312Packages.cleanlab
- python312Packages.cleanlab.dist
- python312Packages.lineax
- python312Packages.lineax.dist
- python312Packages.nutpie
- python312Packages.nutpie.dist
- python312Packages.optimistix
- python312Packages.optimistix.dist
- python312Packages.pettingzoo
- python312Packages.pettingzoo.dist
- python312Packages.pymanopt
- python312Packages.pymanopt.dist
- python312Packages.pymc
- python312Packages.pymc.dist
- python312Packages.pytensor
- python312Packages.pytensor.dist
- python312Packages.shimmy
- python312Packages.shimmy.dist
- python312Packages.tianshou
- python312Packages.tianshou.dist
- python313Packages.array-api-compat
- python313Packages.array-api-compat.dist

  :white_check_mark: 130 packages built:

- python312Packages.ale-py
- python312Packages.ale-py.dist
- python312Packages.array-api-compat
- python312Packages.array-api-compat.dist
- python312Packages.arviz
- python312Packages.arviz.dist
- python312Packages.augmax
- python312Packages.augmax.dist
- python312Packages.blackjax
- python312Packages.blackjax.dist
- python312Packages.brax
- python312Packages.brax.dist
- python312Packages.chex
- python312Packages.chex.dist
- python312Packages.corner
- python312Packages.corner.dist
- python312Packages.dalle-mini
- python312Packages.dalle-mini.dist
- python312Packages.deepface
- python312Packages.deepface.dist
- python312Packages.distrax
- python312Packages.distrax.dist
- python312Packages.dm-haiku
- python312Packages.dm-haiku.dist
- python312Packages.edward
- python312Packages.edward.dist
- python312Packages.equinox
- python312Packages.equinox.dist
- python312Packages.evosax
- python312Packages.evosax.dist
- python312Packages.flax
- python312Packages.flax.dist
- python312Packages.flowjax
- python312Packages.flowjax.dist
- python312Packages.flowmc
- python312Packages.flowmc.dist
- python312Packages.gymnasium
- python312Packages.gymnasium.dist
- python312Packages.jax
- python312Packages.jax-cuda12-pjrt
- python312Packages.jax-cuda12-plugin
- python312Packages.jax.dist
- python312Packages.jaxlib (python312Packages.jaxlib-bin)
- python312Packages.jaxlib.dist (python312Packages.jaxlib-bin.dist)
- python312Packages.jaxopt
- python312Packages.jaxopt.dist
- python312Packages.jmp
- python312Packages.jmp.dist
- python312Packages.keras
- python312Packages.keras.dist
- python312Packages.mhcflurry
- python312Packages.mhcflurry.dist
- python312Packages.minari
- python312Packages.minari.dist
- python312Packages.mtcnn
- python312Packages.mtcnn.dist
- python312Packages.mujoco-mjx
- python312Packages.mujoco-mjx.dist
- python312Packages.nifty8
- python312Packages.nifty8.dist
- python312Packages.numpyro
- python312Packages.numpyro.dist
- python312Packages.optax
- python312Packages.optax.dist
- python312Packages.optax.testsout
- python312Packages.orbax-checkpoint
- python312Packages.orbax-checkpoint.dist
- python312Packages.paramax
- python312Packages.paramax.dist
- python312Packages.retinaface
- python312Packages.retinaface.dist
- python312Packages.rlax
- python312Packages.rlax.dist
- python312Packages.skrl
- python312Packages.skrl.dist
- python312Packages.stable-baselines3
- python312Packages.stable-baselines3.dist
- python312Packages.tensorflow-probability
- python312Packages.tensorflow-probability.dist
- python312Packages.torchrl
- python312Packages.torchrl.dist
- python312Packages.treescope
- python312Packages.treescope.dist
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
- python313Packages.augmax
- python313Packages.augmax.dist
- python313Packages.blackjax
- python313Packages.blackjax.dist
- python313Packages.chex
- python313Packages.chex.dist
- python313Packages.equinox
- python313Packages.equinox.dist
- python313Packages.flowmc
- python313Packages.flowmc.dist
- python313Packages.jax
- python313Packages.jax-cuda12-pjrt
- python313Packages.jax-cuda12-plugin
- python313Packages.jax.dist
- python313Packages.jaxlib (python313Packages.jaxlib-bin)
- python313Packages.jaxlib.dist (python313Packages.jaxlib-bin.dist)
- python313Packages.jaxopt
- python313Packages.jaxopt.dist
- python313Packages.jmp
- python313Packages.jmp.dist
- python313Packages.lineax
- python313Packages.lineax.dist
- python313Packages.mujoco-mjx
- python313Packages.mujoco-mjx.dist
- python313Packages.nifty8
- python313Packages.nifty8.dist
- python313Packages.optax
- python313Packages.optax.dist
- python313Packages.optax.testsout
- python313Packages.optimistix
- python313Packages.optimistix.dist
- python313Packages.orbax-checkpoint
- python313Packages.orbax-checkpoint.dist
- python313Packages.paramax
- python313Packages.paramax.dist
- python313Packages.treescope
- python313Packages.treescope.dist

---
### `aarch64-darwin`

  :x: 41 packages failed to build:

- minari (python313Packages.minari)
- minari.dist (python313Packages.minari.dist)
- python312Packages.bambi
- python312Packages.bambi.dist
- python312Packages.dalle-mini
- python312Packages.dalle-mini.dist
- python312Packages.pymanopt
- python312Packages.pymanopt.dist
- python313Packages.array-api-compat
- python313Packages.array-api-compat.dist
- python313Packages.augmax
- python313Packages.augmax.dist
- python313Packages.blackjax
- python313Packages.blackjax.dist
- python313Packages.chex
- python313Packages.chex.dist
- python313Packages.equinox
- python313Packages.equinox.dist
- python313Packages.flowmc
- python313Packages.flowmc.dist
- python313Packages.jax
- python313Packages.jax.dist
- python313Packages.jaxopt
- python313Packages.jaxopt.dist
- python313Packages.jmp
- python313Packages.jmp.dist
- python313Packages.lineax
- python313Packages.lineax.dist
- python313Packages.nifty8
- python313Packages.nifty8.dist
- python313Packages.optax
- python313Packages.optax.dist
- python313Packages.optax.testsout
- python313Packages.optimistix
- python313Packages.optimistix.dist
- python313Packages.orbax-checkpoint
- python313Packages.orbax-checkpoint.dist
- python313Packages.paramax
- python313Packages.paramax.dist
- python313Packages.treescope
- python313Packages.treescope.dist

  :white_check_mark: 75 packages built:

- python312Packages.array-api-compat
- python312Packages.array-api-compat.dist
- python312Packages.augmax
- python312Packages.augmax.dist
- python312Packages.blackjax
- python312Packages.blackjax.dist
- python312Packages.chex
- python312Packages.chex.dist
- python312Packages.deepface
- python312Packages.deepface.dist
- python312Packages.dm-haiku
- python312Packages.dm-haiku.dist
- python312Packages.edward
- python312Packages.edward.dist
- python312Packages.equinox
- python312Packages.equinox.dist
- python312Packages.evosax
- python312Packages.evosax.dist
- python312Packages.flax
- python312Packages.flax.dist
- python312Packages.flowjax
- python312Packages.flowjax.dist
- python312Packages.flowmc
- python312Packages.flowmc.dist
- python312Packages.jax
- python312Packages.jax.dist
- python312Packages.jaxlib (python312Packages.jaxlib-bin)
- python312Packages.jaxlib.dist (python312Packages.jaxlib-bin.dist)
- python312Packages.jaxopt
- python312Packages.jaxopt.dist
- python312Packages.jmp
- python312Packages.jmp.dist
- python312Packages.keras
- python312Packages.keras.dist
- python312Packages.lineax
- python312Packages.lineax.dist
- python312Packages.mhcflurry
- python312Packages.mhcflurry.dist
- python312Packages.minari
- python312Packages.minari.dist
- python312Packages.mtcnn
- python312Packages.mtcnn.dist
- python312Packages.nifty8
- python312Packages.nifty8.dist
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
- python312Packages.paramax
- python312Packages.paramax.dist
- python312Packages.pymc
- python312Packages.pymc.dist
- python312Packages.pytensor
- python312Packages.pytensor.dist
- python312Packages.retinaface
- python312Packages.retinaface.dist
- python312Packages.tensorflow-probability
- python312Packages.tensorflow-probability.dist
- python312Packages.treescope
- python312Packages.treescope.dist
- python312Packages.tyro
- python312Packages.tyro.dist
- python312Packages.vqgan-jax
- python312Packages.vqgan-jax.dist
- python312Packages.waymax
- python312Packages.waymax.dist
- python313Packages.jaxlib (python313Packages.jaxlib-bin)
- python313Packages.jaxlib.dist (python313Packages.jaxlib-bin.dist)

---

Error logs: `x86_64-linux`

python312Packages.cleanlab
<pre>  + I think I know this
FAILED tests/test_token_classification.py::test_color_sentence[case_sensitive] - AssertionError: assert 'A good reason for a test' == 'A good reaso...a\x1b[0m test'

  - A good reason for a test
  ?                   ----- ----
  + A good reason for a test
FAILED tests/test_token_classification.py::test_color_sentence[only_word_boundary] - AssertionError: assert 'ab ab a b ab' == 'ab \x1b[31mab a\x1b[0m b ab'

  - ab ab a b ab
  + ab ab a b ab
FAILED tests/test_token_classification.py::test_color_sentence[non_overlapping_substrings] - AssertionError: assert 'ab ab ab ab' == '\x1b[31mab a...mab a\x1b[0mb'

  - ab ab ab ab
  + ab ab ab ab
FAILED tests/test_token_classification.py::test_color_sentence[issue_403-escape_special_regex_characters] - AssertionError: assert 'Alan John Pe...) Taylor died' == 'Alan John Pe...) Taylor died'

  - Alan John Percivale (A.j.p.) Taylor died
  ?                     ----- ----
  + Alan John Percivale (A.j.p.) Taylor died
= 9 failed, 1037 passed, 5 deselected, 2 xfailed, 12405 warnings in 939.86s (0:15:39) =</pre>

python312Packages.pytensor
<pre>11.95s call     tests/link/jax/test_pad.py::test_jax_pad[symmetric]
11.37s call     tests/link/c/test_cmodule.py::test_cache_race_condition
11.33s call     tests/link/numba/test_scan.py::test_grad_sitsot
11.18s call     tests/link/numba/test_slinalg.py::test_lu_solve[b_col_vec-no_overwrite-trans = True]
11.11s call     tests/link/numba/test_slinalg.py::TestSolves::test_solve[sym-b_col_vec-no_overwrite-lower=True]
11.07s call     tests/link/numba/test_pad.py::test_numba_pad[maximum_default]
10.79s call     tests/compile/test_debugmode.py::test_debugmode_basic
10.34s call     tests/link/numba/test_pad.py::test_numba_pad[wrap]
10.13s call     tests/link/numba/test_pad.py::test_numba_pad[maximum_tuple]
10.04s call     tests/link/jax/test_pad.py::test_jax_pad[linear_ramp_tuple]
10.02s call     tests/link/numba/test_slinalg.py::test_lu_solve[b_matrix-overwrite_b-trans = True]
9.59s call     tests/link/numba/test_slinalg.py::test_lu_solve[b_col_vec-overwrite_b-trans = True]
9.44s call     tests/link/numba/test_slinalg.py::test_lu_solve[b_matrix-no_overwrite-trans = True]
=========================== short test summary info ============================
FAILED tests/sparse/test_basic.py::TestSparseInferShape::test_add_sd - ValueError: dtype attribute is not a valid dtype instance
FAILED tests/sparse/test_basic.py::TestAddMul::test_AddSD - ValueError: dtype attribute is not a valid dtype instance
FAILED tests/sparse/test_basic.py::TestAddMul::test_AddDS - ValueError: dtype attribute is not a valid dtype instance
FAILED tests/test_gradient.py::TestZeroGrad::test_grad - ValueError: dtype attribute is not a valid dtype instance
FAILED tests/test_gradient.py::TestZeroGrad::test_rop - ValueError: dtype attribute is not a valid dtype instance
= 5 failed, 2138 passed, 107 skipped, 27 xfailed, 441 warnings in 2808.74s (0:46:48) =</pre>

python312Packages.torchrl
<pre>SKIPPED [1] test/test_transforms.py:8910: Testing VIP on cuda only
SKIPPED [2] test/test_transforms.py:8928: Testing VIP on cuda only
SKIPPED [4] test/test_transforms.py:8964: Testing VIP on cuda only
SKIPPED [1] test/test_transforms.py:9061: Testing VIP on cuda only
SKIPPED [8] test/test_transforms.py:9151: Testing VIP on cuda only
SKIPPED [2] test/test_transforms.py:9198: Testing VIP on cuda only
SKIPPED [1] test/test_transforms.py:9307: VC1 should run on cuda
SKIPPED [2] test/test_transforms.py:9325: VC1 should run on cuda
SKIPPED [1] test/test_transforms.py:9346: VC1 should run on cuda
SKIPPED [1] test/test_transforms.py:9363: VC1 should run on cuda
SKIPPED [2] test/test_transforms.py:9382: VC1 should run on cuda
SKIPPED [2] test/test_transforms.py:9461: VC1 should run on cuda
SKIPPED [1] test/test_transforms.py:9781: Nested spawned multiprocessed is currently failing in python 3.11. See https://github.com/python/cpython/pull/108568 for info and fix.
SKIPPED [1] test/test_transforms.py:10165: Nested spawned multiprocessed is currently failing in python 3.11. See https://github.com/python/cpython/pull/108568 for info and fix.
SKIPPED [1] test/test_transforms.py:10726: no cuda device found
SKIPPED [1] test/test_transforms.py:11402: no dm_control detected
SKIPPED [1] test/test_transforms.py:13683: Tested elsewhere
SKIPPED [1] test/test_transforms.py:13686: Tested elsewhere
FAILED test/test_collector.py::TestCollectorGeneric::test_env_that_errors[MultiaSyncDataCollector] - ValueError: process object is closed
= 1 failed, 20336 passed, 4583 skipped, 1251 deselected, 87404 warnings in 1850.31s (0:30:50) =</pre>

---

Error logs: `aarch64-linux`

python312Packages.cleanlab
<pre>  + I think I know this
FAILED tests/test_token_classification.py::test_color_sentence[case_sensitive] - AssertionError: assert 'A good reason for a test' == 'A good reaso...a\x1b[0m test'

  - A good reason for a test
  ?                   ----- ----
  + A good reason for a test
FAILED tests/test_token_classification.py::test_color_sentence[only_word_boundary] - AssertionError: assert 'ab ab a b ab' == 'ab \x1b[31mab a\x1b[0m b ab'

  - ab ab a b ab
  + ab ab a b ab
FAILED tests/test_token_classification.py::test_color_sentence[non_overlapping_substrings] - AssertionError: assert 'ab ab ab ab' == '\x1b[31mab a...mab a\x1b[0mb'

  - ab ab ab ab
  + ab ab ab ab
FAILED tests/test_token_classification.py::test_color_sentence[issue_403-escape_special_regex_characters] - AssertionError: assert 'Alan John Pe...) Taylor died' == 'Alan John Pe...) Taylor died'

  - Alan John Percivale (A.j.p.) Taylor died
  ?                     ----- ----
  + Alan John Percivale (A.j.p.) Taylor died
= 9 failed, 1037 passed, 5 deselected, 2 xfailed, 73198 warnings in 2918.81s (0:48:38) =</pre>

python312Packages.lineax
<pre>plugins: jaxtyping-0.3.2
collected 4 items

tests/test_norm.py ....                                                  [100%]

============================== 4 passed in 2.58s ===============================
============================= test session starts ==============================
platform linux -- Python 3.12.11, pytest-8.3.5, pluggy-1.6.0
rootdir: /build/source
configfile: pyproject.toml
plugins: jaxtyping-0.3.2
collected 320 items

tests/test_jvp.py ...................................................... [ 16%]
........................................................................ [ 39%]
........................................................................ [ 61%]
........................................................................ [ 84%]
..................................................                       [100%]

======================= 320 passed in 168.62s (0:02:48) ========================</pre>

python312Packages.pytensor
<pre>7.31s call     tests/link/numba/test_slinalg.py::TestSolves::test_solve[sym-b_col_vec-no_overwrite-lower=True]
7.31s call     tests/compile/function/test_pfunc.py::TestPfunc::test_shared_mutable
7.29s call     tests/compile/test_debugmode.py::test_debugmode_basic
7.20s call     tests/link/numba/test_slinalg.py::test_lu_solve[b_matrix-overwrite_b-trans = True]
7.17s call     tests/link/jax/test_pad.py::test_jax_pad[linear_ramp_tuple]
7.11s call     tests/compile/test_compilelock.py::test_locking_multiprocess_spawn
7.08s call     tests/scalar/test_basic.py::TestUpgradeToFloat::test_true_div
7.07s call     tests/link/jax/test_pad.py::test_jax_pad[edge]
6.89s call     tests/link/jax/test_pad.py::test_jax_pad[wrap]
6.83s call     tests/link/numba/test_pad.py::test_numba_pad[maximum_tuple]
6.64s call     tests/graph/test_compute_test_value.py::TestComputeTestValue::test_scan
6.50s call     tests/link/numba/test_slinalg.py::test_lu_solve[b_col_vec-no_overwrite-trans = True]
6.48s call     tests/link/numba/test_scan.py::test_mitmots_basic
=========================== short test summary info ============================
FAILED tests/sparse/test_basic.py::TestSparseInferShape::test_add_sd - ValueError: dtype attribute is not a valid dtype instance
FAILED tests/sparse/test_basic.py::TestAddMul::test_AddSD - ValueError: dtype attribute is not a valid dtype instance
FAILED tests/sparse/test_basic.py::TestAddMul::test_AddDS - ValueError: dtype attribute is not a valid dtype instance
FAILED tests/test_gradient.py::TestZeroGrad::test_grad - ValueError: dtype attribute is not a valid dtype instance
FAILED tests/test_gradient.py::TestZeroGrad::test_rop - ValueError: dtype attribute is not a valid dtype instance
= 5 failed, 2138 passed, 107 skipped, 27 xfailed, 441 warnings in 2098.16s (0:34:58) =</pre>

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

/nix/store/yjkf57jzslww9bkz495qif0x26yyy9py-python3.12-pytensor-2.31.3/lib/python3.12/site-packages/pytensor/scalar/basic.py:3633: ValueError
------------------------------ Captured log call -------------------------------
WARNING  pymc.sampling.mcmc:mcmc.py:787 Only 50 samples per chain. Reliable r-hat and ESS diagnostics require longer chains for accurate estimate.
=========================== short test summary info ============================
FAILED tests/test_models.py::TestVonMises::test_vonmises_regression - ValueError: dtype attribute is not a valid dtype instance
===== 1 failed, 140 passed, 1 skipped, 116 deselected in 936.30s (0:15:36) =====</pre>

python313Packages.jax
<pre>                executable_devices=executable_devices,
                compile_options=options,
                host_callbacks=host_callbacks,
            )
          # Some backends don't have `host_callbacks` option yet
          # TODO(sharadmv): remove this fallback when all backends allow `compile`
          # to take in `host_callbacks`
>         return backend.compile_and_load(
              built_c,
              executable_devices=executable_devices,
              compile_options=options,
          )
E         jaxlib._jax.XlaRuntimeError: INTERNAL: Failed to materialize symbols: { (<xla_jit_dylib_1>, { _sine_cosine_fusion }) }

jax/_src/compiler.py:385: XlaRuntimeError
----------------------------- Captured stderr call -----------------------------
E0618 12:22:18.424917 30880531 execution_engine.cc:54] LLVM compilation error: Symbols not found: [ _cosf ]
=========================== short test summary info ============================
FAILED tests/pmap_test.py::PythonPmapTest::test_remat_of_pmap_new - jaxlib._jax.XlaRuntimeError: INTERNAL: Failed to materialize symbols: { (<xla_jit_dylib_1>, { _sine_cosine_fusion }) }
========= 1 failed, 29028 passed, 36096 skipped in 6217.13s (1:43:37) ==========</pre>
