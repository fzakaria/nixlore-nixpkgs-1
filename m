From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] R updates
Date: Sat, 21 Jun 2025 10:38:33 +0000
Message-ID: <416842.c2993512894@nixpkgs.nixlore.dev>
In-Reply-To: <416842@nixpkgs.nixlore.dev>
References: <416842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416842#issuecomment-2993512894
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With https://github.com/NixOS/nixpkgs/pull/416177 merged, quarto and Rstudio should be fixed now

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 416842`
Commit: `de89502743c02119237c43bf6272b45ee97911b5`

---
### `x86_64-linux`

  :fast_forward: 1 package blacklisted:

- tests.pkg-config.defaultPkgConfigPackages.tests-combined

  :x: 15 packages failed to build:

- jasp-desktop
- python312Packages.cnvkit
- python312Packages.cnvkit.dist
- python312Packages.flyingsquid
- python312Packages.flyingsquid.dist
- python312Packages.pgmpy
- python312Packages.pgmpy.dist
- python313Packages.cnvkit
- python313Packages.cnvkit.dist
- python313Packages.flyingsquid
- python313Packages.flyingsquid.dist
- python313Packages.pgmpy
- python313Packages.pgmpy.dist
- sage
- sageWithDoc

  :white_check_mark: 39 packages built:

- R
- R.tex
- cantor (libsForQt5.cantor, plasma5Packages.cantor)
- git-unroll
- golden-cheetah-bin
- jetbrains.dataspell
- labplot
- postgresql13Packages.plr
- postgresql14Packages.plr
- postgresql15Packages.plr
- postgresql16Packages.plr
- postgresqlPackages.plr (postgresql17Packages.plr)
- python312Packages.rchitect
- python312Packages.rchitect.dist
- python312Packages.rpy2
- python312Packages.rpy2.dist
- python312Packages.xgboost
- python312Packages.xgboost.dist
- python313Packages.rchitect
- python313Packages.rchitect.dist
- python313Packages.rpy2
- python313Packages.rpy2.dist
- python313Packages.xgboost
- python313Packages.xgboost.dist
- quarto
- radian
- radian.dist
- resorter
- rstudio
- rstudio-server
- rstudioServerWrapper
- rstudioWrapper
- spark (spark3, spark_3_5)
- spark_3_4
- spip
- tests.pkg-config.defaultPkgConfigPackages.libR
- vscode-extensions.reditorsupport.r
- xgboost
- xgboostWithCuda

---

Error logs: `x86_64-linux`

python312Packages.pgmpy
<pre>  /build/source/pgmpy/sampling/NUTS.py:187: RuntimeWarning: invalid value encountered in divide
    if np.random.rand() < candidate_set_size2 / (

pgmpy/tests/test_sampling/test_continuous_sampling.py::TestNUTSInference::test_sampling
  /build/source/pgmpy/sampling/NUTS.py:589: RuntimeWarning: invalid value encountered in divide
    if np.random.rand() < candidate_set_size2 / (

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED pgmpy/tests/test_estimators/test_MirrorDescentEstimator.py::TestMarginalEstimator::test_estimate_example_smoke_test - AssertionError:
Arrays are not equal

Mismatched elements: 3 / 4 (75%)
Max absolute difference among violations: 1.11022302e-16
Max relative difference among violations: 1.11022302e-16
 ACTUAL: array([[1., 1.],
       [1., 2.]])
 DESIRED: array([[1., 1.],
       [1., 2.]])
= 1 failed, 1157 passed, 22 skipped, 16 deselected, 532 warnings in 1382.37s (0:23:02) =</pre>

python313Packages.pgmpy
<pre>  /build/source/pgmpy/sampling/NUTS.py:187: RuntimeWarning: invalid value encountered in divide
    if np.random.rand() < candidate_set_size2 / (

pgmpy/tests/test_sampling/test_continuous_sampling.py::TestNUTSInference::test_sampling
  /build/source/pgmpy/sampling/NUTS.py:589: RuntimeWarning: invalid value encountered in divide
    if np.random.rand() < candidate_set_size2 / (

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED pgmpy/tests/test_estimators/test_MirrorDescentEstimator.py::TestMarginalEstimator::test_estimate_example_smoke_test - AssertionError:
Arrays are not equal

Mismatched elements: 3 / 4 (75%)
Max absolute difference among violations: 1.11022302e-16
Max relative difference among violations: 1.11022302e-16
 ACTUAL: array([[1., 1.],
       [1., 2.]])
 DESIRED: array([[1., 1.],
       [1., 2.]])
= 1 failed, 1157 passed, 22 skipped, 16 deselected, 532 warnings in 550.08s (0:09:10) =</pre>
