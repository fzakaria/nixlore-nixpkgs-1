From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.uproot: 5.6.2 -> 5.6.3
Date: Tue, 08 Jul 2025 08:42:23 +0000
Message-ID: <423426.c3047933838@nixpkgs.nixlore.dev>
In-Reply-To: <423426@nixpkgs.nixlore.dev>
References: <423426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423426#issuecomment-3047933838
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 423426`

Logs: https://github.com/GaetanLepage/nixpkgs-review-gha/actions/runs/16137299401

---
### `x86_64-linux`

  :white_check_mark: 28 packages built:

- python312Packages.coffea
- python312Packages.coffea.dist
- python312Packages.dask-awkward
- python312Packages.dask-awkward.dist
- python312Packages.dask-histogram
- python312Packages.dask-histogram.dist
- python312Packages.fastjet
- python312Packages.fastjet.dist
- python312Packages.mplhep
- python312Packages.mplhep.dist
- python312Packages.uproot
- python312Packages.uproot.dist
- python312Packages.vector
- python312Packages.vector.dist
- python313Packages.coffea
- python313Packages.coffea.dist
- python313Packages.dask-awkward
- python313Packages.dask-awkward.dist
- python313Packages.dask-histogram
- python313Packages.dask-histogram.dist
- python313Packages.fastjet
- python313Packages.fastjet.dist
- python313Packages.mplhep
- python313Packages.mplhep.dist
- python313Packages.uproot
- python313Packages.uproot.dist
- python313Packages.vector
- python313Packages.vector.dist

---
### `aarch64-linux`

  :white_check_mark: 28 packages built:

- python312Packages.coffea
- python312Packages.coffea.dist
- python312Packages.dask-awkward
- python312Packages.dask-awkward.dist
- python312Packages.dask-histogram
- python312Packages.dask-histogram.dist
- python312Packages.fastjet
- python312Packages.fastjet.dist
- python312Packages.mplhep
- python312Packages.mplhep.dist
- python312Packages.uproot
- python312Packages.uproot.dist
- python312Packages.vector
- python312Packages.vector.dist
- python313Packages.coffea
- python313Packages.coffea.dist
- python313Packages.dask-awkward
- python313Packages.dask-awkward.dist
- python313Packages.dask-histogram
- python313Packages.dask-histogram.dist
- python313Packages.fastjet
- python313Packages.fastjet.dist
- python313Packages.mplhep
- python313Packages.mplhep.dist
- python313Packages.uproot
- python313Packages.uproot.dist
- python313Packages.vector
- python313Packages.vector.dist

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python313Packages.coffea
- python313Packages.coffea.dist

  :white_check_mark: 26 packages built:

- python312Packages.coffea
- python312Packages.coffea.dist
- python312Packages.dask-awkward
- python312Packages.dask-awkward.dist
- python312Packages.dask-histogram
- python312Packages.dask-histogram.dist
- python312Packages.fastjet
- python312Packages.fastjet.dist
- python312Packages.mplhep
- python312Packages.mplhep.dist
- python312Packages.uproot
- python312Packages.uproot.dist
- python312Packages.vector
- python312Packages.vector.dist
- python313Packages.dask-awkward
- python313Packages.dask-awkward.dist
- python313Packages.dask-histogram
- python313Packages.dask-histogram.dist
- python313Packages.fastjet
- python313Packages.fastjet.dist
- python313Packages.mplhep
- python313Packages.mplhep.dist
- python313Packages.uproot
- python313Packages.uproot.dist
- python313Packages.vector
- python313Packages.vector.dist

---

Error logs: `x86_64-darwin`

python313Packages.coffea
<pre>    warnings.warn(

tests/test_lookup_tools.py::test_rochester
  /nix/store/01mlgzx6m6f6a8di8m209ifzdqxzc3nn-python3.13-dask-awkward-2025.5.0/lib/python3.13/site-packages/dask_awkward/lib/structure.py:911: UserWarning: Please ensure that dask.awkward<num, npartitions=1>
          is partitionwise-compatible with dask.awkward<apply, npartitions=1>
          (e.g. counts comes from a dak.num(array, axis=1)),
          otherwise this unflatten operation will fail when computed!
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_nanoevents.py::test_missing_eventIds_warning_dask - RuntimeError: Cluster failed to start: Timed out trying to connect to tcp:/...
SKIPPED [1] tests/test_ml_tools.py:81: could not import 'tritonclient': No module named 'tritonclient'
SKIPPED [1] tests/test_ml_tools.py:134: could not import 'torch': No module named 'torch'
SKIPPED [1] tests/test_ml_tools.py:180: could not import 'tensorflow': No module named 'tensorflow'
SKIPPED [1] tests/test_ml_tools.py:256: could not import 'xgboost': No module named 'xgboost'
SKIPPED [2] tests/test_nanoevents_physlite.py:32: temporarily disabled because of uproot issue #1267 https://github.com/scikit-hep/uproot5/issues/1267
SKIPPED [1] tests/test_taskvine.py:50: test needs a conda environment with coffea and ndcctools
XFAIL tests/test_preloaded.py::test_preloaded_nanoevents - reason: preloaded nanoevents doesn't support dask yet
= 1 failed, 357 passed, 7 skipped, 1 xfailed, 184729 warnings in 1500.14s (0:25:00) =</pre>

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 28 packages built:

- python312Packages.coffea
- python312Packages.coffea.dist
- python312Packages.dask-awkward
- python312Packages.dask-awkward.dist
- python312Packages.dask-histogram
- python312Packages.dask-histogram.dist
- python312Packages.fastjet
- python312Packages.fastjet.dist
- python312Packages.mplhep
- python312Packages.mplhep.dist
- python312Packages.uproot
- python312Packages.uproot.dist
- python312Packages.vector
- python312Packages.vector.dist
- python313Packages.coffea
- python313Packages.coffea.dist
- python313Packages.dask-awkward
- python313Packages.dask-awkward.dist
- python313Packages.dask-histogram
- python313Packages.dask-histogram.dist
- python313Packages.fastjet
- python313Packages.fastjet.dist
- python313Packages.mplhep
- python313Packages.mplhep.dist
- python313Packages.uproot
- python313Packages.uproot.dist
- python313Packages.vector
- python313Packages.vector.dist
