From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.qcodes: 0.52.0 -> 0.53.0
Date: Mon, 21 Jul 2025 21:36:47 +0000
Message-ID: <419705.c3099224105@nixpkgs.nixlore.dev>
In-Reply-To: <419705@nixpkgs.nixlore.dev>
References: <419705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419705#issuecomment-3099224105
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 419705 `

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/16428426567

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- python312Packages.qcodes
- python312Packages.qcodes-contrib-drivers
- python312Packages.qcodes-contrib-drivers.dist
- python312Packages.qcodes.dist
- python313Packages.qcodes
- python313Packages.qcodes-contrib-drivers
- python313Packages.qcodes-contrib-drivers.dist
- python313Packages.qcodes.dist

---

Error logs: `x86_64-linux`

python312Packages.qcodes
<pre>16.83s call     tests/dataset/dond/test_do2d.py::test_do2d_verify_shape[Multi2DSetPointParam-True-True]
16.76s call     tests/dataset/dond/test_doNd.py::test_dond_2d_verify_shape[MultiSetPointParam]
16.67s call     tests/dataset/dond/test_doNd.py::test_dond_0d_verify_shape[Multi2DSetPointParam2Sizes]
16.40s call     tests/dataset/dond/test_do1d.py::test_do1d_verify_shape[Multi2DSetPointParam2Sizes]
16.10s call     tests/dataset/dond/test_do2d.py::test_do2d_verify_shape[Multi2DSetPointParam-True-False]
16.00s call     tests/dataset/dond/test_do0d.py::test_do0d_verify_shape[Multi2DSetPointParam]
=========================== short test summary info ============================
FAILED tests/dataset/dond/test_do2d.py::test_do2d_plot[None-True] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_do2d.py::test_do2d_plot[True-None] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_do2d.py::test_do2d_plot[True-True] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_do2d.py::test_do2d_plot[False-True] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_doNd.py::test_dond_2d_plot[None-True] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_doNd.py::test_dond_2d_plot[True-None] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_doNd.py::test_dond_2d_plot[True-True] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_doNd.py::test_dond_2d_plot[False-True] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_doNd.py::test_dond_2d_multiple_datasets_plot[None-True] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_doNd.py::test_dond_2d_multiple_datasets_plot[True-None] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_doNd.py::test_dond_2d_multiple_datasets_plot[True-True] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_doNd.py::test_dond_2d_multiple_datasets_plot[False-True] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
===== 12 failed, 2497 passed, 270 skipped, 6 xfailed in 507.29s (0:08:27) ======</pre>

python313Packages.qcodes
<pre>16.56s call     tests/dataset/dond/test_do2d.py::test_do2d_verify_shape[Multi2DSetPointParam-True-False]
16.52s call     tests/dataset/dond/test_do2d.py::test_do2d_verify_shape[Multi2DSetPointParam2Sizes-True-False]
16.42s call     tests/dataset/dond/test_do1d.py::test_do1d_verify_shape[Multi2DSetPointParam2Sizes]
16.32s call     tests/dataset/dond/test_do0d.py::test_do0d_verify_shape[Multi2DSetPointParam]
16.06s call     tests/dataset/dond/test_doNd.py::test_dond_2d_verify_shape[MultiSetPointParam]
15.84s call     tests/dataset/dond/test_do2d.py::test_do2d_verify_shape[Multi2DSetPointParam-True-True]
=========================== short test summary info ============================
FAILED tests/dataset/dond/test_do2d.py::test_do2d_plot[None-True] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_do2d.py::test_do2d_plot[True-None] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_do2d.py::test_do2d_plot[True-True] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_do2d.py::test_do2d_plot[False-True] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_doNd.py::test_dond_2d_plot[None-True] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_doNd.py::test_dond_2d_plot[True-None] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_doNd.py::test_dond_2d_plot[True-True] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_doNd.py::test_dond_2d_plot[False-True] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_doNd.py::test_dond_2d_multiple_datasets_plot[None-True] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_doNd.py::test_dond_2d_multiple_datasets_plot[True-None] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_doNd.py::test_dond_2d_multiple_datasets_plot[True-True] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_doNd.py::test_dond_2d_multiple_datasets_plot[False-True] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
===== 12 failed, 2497 passed, 270 skipped, 6 xfailed in 505.27s (0:08:25) ======</pre>

---
### `aarch64-linux`

  :x: 8 packages failed to build:

- python312Packages.qcodes
- python312Packages.qcodes-contrib-drivers
- python312Packages.qcodes-contrib-drivers.dist
- python312Packages.qcodes.dist
- python313Packages.qcodes
- python313Packages.qcodes-contrib-drivers
- python313Packages.qcodes-contrib-drivers.dist
- python313Packages.qcodes.dist

---

Error logs: `aarch64-linux`

python312Packages.qcodes
<pre>14.05s call     tests/dataset/dond/test_do2d.py::test_do2d_verify_shape[Multi2DSetPointParam-False-False]
13.98s call     tests/dataset/dond/test_do1d.py::test_do1d_verify_shape[MultiSetPointParam]
13.98s call     tests/dataset/dond/test_doNd.py::test_dond_2d_verify_shape[Multi2DSetPointParam]
13.82s call     tests/dataset/dond/test_do2d.py::test_do2d_verify_shape[Multi2DSetPointParam2Sizes-True-True]
13.77s call     tests/dataset/dond/test_do2d.py::test_do2d_verify_shape[Multi2DSetPointParam2Sizes-True-False]
13.74s call     tests/dataset/dond/test_do1d.py::test_do1d_verify_shape[Multi2DSetPointParam2Sizes]
=========================== short test summary info ============================
FAILED tests/dataset/dond/test_do2d.py::test_do2d_plot[None-True] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_do2d.py::test_do2d_plot[True-None] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_do2d.py::test_do2d_plot[True-True] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_do2d.py::test_do2d_plot[False-True] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_doNd.py::test_dond_2d_plot[None-True] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_doNd.py::test_dond_2d_plot[True-None] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_doNd.py::test_dond_2d_plot[True-True] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_doNd.py::test_dond_2d_plot[False-True] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_doNd.py::test_dond_2d_multiple_datasets_plot[None-True] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_doNd.py::test_dond_2d_multiple_datasets_plot[True-None] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_doNd.py::test_dond_2d_multiple_datasets_plot[True-True] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_doNd.py::test_dond_2d_multiple_datasets_plot[False-True] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
===== 12 failed, 2497 passed, 270 skipped, 6 xfailed in 372.18s (0:06:12) ======</pre>

python313Packages.qcodes
<pre>14.04s call     tests/dataset/dond/test_do1d.py::test_do1d_verify_shape[MultiSetPointParam]
14.03s call     tests/dataset/dond/test_do0d.py::test_do0d_verify_shape[Multi2DSetPointParam]
13.88s call     tests/dataset/dond/test_do2d.py::test_do2d_verify_shape[Multi2DSetPointParam2Sizes-True-True]
13.86s call     tests/dataset/dond/test_do1d.py::test_do1d_verify_shape[Multi2DSetPointParam2Sizes]
13.81s call     tests/dataset/dond/test_doNd.py::test_dond_2d_verify_shape[Multi2DSetPointParam]
13.66s call     tests/dataset/dond/test_doNd.py::test_dond_1d_verify_shape[MultiSetPointParam]
=========================== short test summary info ============================
FAILED tests/dataset/dond/test_do2d.py::test_do2d_plot[None-True] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_do2d.py::test_do2d_plot[True-None] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_do2d.py::test_do2d_plot[True-True] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_do2d.py::test_do2d_plot[False-True] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_doNd.py::test_dond_2d_plot[None-True] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_doNd.py::test_dond_2d_plot[True-None] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_doNd.py::test_dond_2d_plot[True-True] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_doNd.py::test_dond_2d_plot[False-True] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_doNd.py::test_dond_2d_multiple_datasets_plot[None-True] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_doNd.py::test_dond_2d_multiple_datasets_plot[True-None] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_doNd.py::test_dond_2d_multiple_datasets_plot[True-True] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_doNd.py::test_dond_2d_multiple_datasets_plot[False-True] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
===== 12 failed, 2497 passed, 270 skipped, 6 xfailed in 370.80s (0:06:10) ======</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 8 packages failed to build:

- python312Packages.qcodes
- python312Packages.qcodes-contrib-drivers
- python312Packages.qcodes-contrib-drivers.dist
- python312Packages.qcodes.dist
- python313Packages.qcodes
- python313Packages.qcodes-contrib-drivers
- python313Packages.qcodes-contrib-drivers.dist
- python313Packages.qcodes.dist

---

Error logs: `x86_64-darwin`

python312Packages.qcodes
<pre>15.21s call     tests/dataset/test_data_set_cache.py::test_cache_2d_shape[too_small-True]
15.12s call     tests/dataset/dond/test_do2d.py::test_do2d_verify_shape[Multi2DSetPointParam2Sizes-False-False]
14.18s call     tests/dataset/dond/test_do2d.py::test_do2d_verify_shape[Multi2DSetPointParam-False-True]
14.06s call     tests/dataset/dond/test_do2d.py::test_do2d_verify_shape[Multi2DSetPointParam2Sizes-False-True]
14.03s call     tests/dataset/test_data_set_cache.py::test_cache_2d_shape[correct-False]
13.91s call     tests/dataset/dond/test_do2d.py::test_do2d_verify_shape[Multi2DSetPointParam2Sizes-True-True]
=========================== short test summary info ============================
FAILED tests/dataset/dond/test_doNd.py::test_dond_2d_plot[None-True] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_doNd.py::test_dond_2d_plot[True-None] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_doNd.py::test_dond_2d_plot[True-True] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_doNd.py::test_dond_2d_plot[False-True] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_doNd.py::test_dond_2d_multiple_datasets_plot[None-True] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_doNd.py::test_dond_2d_multiple_datasets_plot[True-None] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_doNd.py::test_dond_2d_multiple_datasets_plot[True-True] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_doNd.py::test_dond_2d_multiple_datasets_plot[False-True] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_do2d.py::test_do2d_plot[None-True] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_do2d.py::test_do2d_plot[True-None] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_do2d.py::test_do2d_plot[True-True] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_do2d.py::test_do2d_plot[False-True] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
===== 12 failed, 2497 passed, 270 skipped, 6 xfailed in 597.34s (0:09:57) ======</pre>

python313Packages.qcodes
<pre>14.50s call     tests/dataset/dond/test_do2d.py::test_do2d_verify_shape[Multi2DSetPointParam2Sizes-False-False]
14.22s call     tests/dataset/test_data_set_cache.py::test_cache_2d_shape[too_large-True]
13.88s call     tests/dataset/dond/test_do2d.py::test_do2d_verify_shape[Multi2DSetPointParam2Sizes-False-True]
13.56s call     tests/dataset/dond/test_do2d.py::test_do2d_verify_shape[MultiSetPointParam-False-True]
13.55s call     tests/dataset/dond/test_do2d.py::test_do2d_verify_shape[Multi2DSetPointParam2Sizes-True-True]
13.40s call     tests/dataset/dond/test_do2d.py::test_do2d_verify_shape[Multi2DSetPointParam-False-True]
=========================== short test summary info ============================
FAILED tests/dataset/dond/test_doNd.py::test_dond_2d_plot[None-True] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_doNd.py::test_dond_2d_plot[True-None] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_doNd.py::test_dond_2d_plot[True-True] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_doNd.py::test_dond_2d_plot[False-True] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_doNd.py::test_dond_2d_multiple_datasets_plot[None-True] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_doNd.py::test_dond_2d_multiple_datasets_plot[True-None] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_doNd.py::test_dond_2d_multiple_datasets_plot[True-True] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_doNd.py::test_dond_2d_multiple_datasets_plot[False-True] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_do2d.py::test_do2d_plot[None-True] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_do2d.py::test_do2d_plot[True-None] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_do2d.py::test_do2d_plot[True-True] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_do2d.py::test_do2d_plot[False-True] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
===== 12 failed, 2497 passed, 270 skipped, 6 xfailed in 585.24s (0:09:45) ======</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 8 packages failed to build:

- python312Packages.qcodes
- python312Packages.qcodes-contrib-drivers
- python312Packages.qcodes-contrib-drivers.dist
- python312Packages.qcodes.dist
- python313Packages.qcodes
- python313Packages.qcodes-contrib-drivers
- python313Packages.qcodes-contrib-drivers.dist
- python313Packages.qcodes.dist

---

Error logs: `aarch64-darwin`

python312Packages.qcodes
<pre>6.46s call     tests/dataset/dond/test_do2d.py::test_do2d_verify_shape[MultiSetPointParam-False-False]
6.33s call     tests/dataset/dond/test_do2d.py::test_do2d_verify_shape[Multi2DSetPointParam2Sizes-False-False]
6.15s call     tests/dataset/test_data_set_cache.py::test_cache_2d_shape[too_small-True]
6.07s call     tests/dataset/dond/test_do2d.py::test_do2d_verify_shape[MultiSetPointParam-True-False]
6.02s call     tests/dataset/dond/test_do2d.py::test_do2d_verify_shape[Multi2DSetPointParam2Sizes-True-True]
5.45s call     tests/dataset/dond/test_do2d.py::test_do2d_verify_shape[Multi2DSetPointParam2Sizes-False-True]
=========================== short test summary info ============================
FAILED tests/dataset/dond/test_doNd.py::test_dond_2d_plot[None-True] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_doNd.py::test_dond_2d_plot[True-None] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_doNd.py::test_dond_2d_plot[True-True] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_doNd.py::test_dond_2d_plot[False-True] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_doNd.py::test_dond_2d_multiple_datasets_plot[None-True] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_doNd.py::test_dond_2d_multiple_datasets_plot[True-None] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_doNd.py::test_dond_2d_multiple_datasets_plot[True-True] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_doNd.py::test_dond_2d_multiple_datasets_plot[False-True] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_do2d.py::test_do2d_plot[None-True] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_do2d.py::test_do2d_plot[True-None] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_do2d.py::test_do2d_plot[True-True] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_do2d.py::test_do2d_plot[False-True] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
===== 12 failed, 2497 passed, 270 skipped, 6 xfailed in 256.10s (0:04:16) ======</pre>

python313Packages.qcodes
<pre>6.24s call     tests/dataset/dond/test_do2d.py::test_do2d_verify_shape[Multi2DSetPointParam-True-False]
6.12s call     tests/dataset/test_data_set_cache.py::test_cache_2d_shape[too_small-True]
5.86s call     tests/dataset/dond/test_do2d.py::test_do2d_verify_shape[MultiSetPointParam-False-False]
5.68s call     tests/dataset/dond/test_do2d.py::test_do2d_verify_shape[MultiSetPointParam-True-True]
5.42s call     tests/dataset/dond/test_do2d.py::test_do2d_verify_shape[MultiSetPointParam-False-True]
5.28s call     tests/dataset/dond/test_do2d.py::test_do2d_verify_shape[Multi2DSetPointParam-False-False]
=========================== short test summary info ============================
FAILED tests/dataset/dond/test_doNd.py::test_dond_2d_plot[None-True] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_doNd.py::test_dond_2d_plot[True-None] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_doNd.py::test_dond_2d_plot[True-True] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_doNd.py::test_dond_2d_plot[False-True] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_doNd.py::test_dond_2d_multiple_datasets_plot[None-True] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_doNd.py::test_dond_2d_multiple_datasets_plot[True-None] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_doNd.py::test_dond_2d_multiple_datasets_plot[True-True] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_doNd.py::test_dond_2d_multiple_datasets_plot[False-True] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_do2d.py::test_do2d_plot[None-True] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_do2d.py::test_do2d_plot[True-None] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_do2d.py::test_do2d_plot[True-True] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
FAILED tests/dataset/dond/test_do2d.py::test_do2d_plot[False-True] - DeprecationWarning: 'mode' parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
===== 12 failed, 2497 passed, 270 skipped, 6 xfailed in 256.21s (0:04:16) ======</pre>
