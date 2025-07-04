From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.awkward: 2.8.4 -> 2.8.5
Date: Fri, 04 Jul 2025 10:09:50 +0000
Message-ID: <422360.c3035346937@nixpkgs.nixlore.dev>
In-Reply-To: <422360@nixpkgs.nixlore.dev>
References: <422360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422360#issuecomment-3035346937
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 422360`

Logs: https://github.com/GaetanLepage/nixpkgs-review-gha/actions/runs/16070916141

---
### `x86_64-linux` (sandbox = true)

  :x: 16 packages failed to build:

- python312Packages.coffea
- python312Packages.coffea.dist
- python312Packages.dask-awkward
- python312Packages.dask-awkward.dist
- python312Packages.dask-histogram
- python312Packages.dask-histogram.dist
- python312Packages.fastjet
- python312Packages.fastjet.dist
- python312Packages.vector
- python312Packages.vector.dist
- python313Packages.coffea
- python313Packages.coffea.dist
- python313Packages.fastjet
- python313Packages.fastjet.dist
- python313Packages.vector
- python313Packages.vector.dist

  :white_check_mark: 32 packages built:

- python312Packages.anndata
- python312Packages.anndata.dist
- python312Packages.awkward
- python312Packages.awkward-cpp
- python312Packages.awkward-cpp.dist
- python312Packages.awkward-pandas
- python312Packages.awkward-pandas.dist
- python312Packages.awkward.dist
- python312Packages.correctionlib
- python312Packages.correctionlib.dist
- python312Packages.mplhep
- python312Packages.mplhep.dist
- python312Packages.uproot
- python312Packages.uproot.dist
- python313Packages.anndata
- python313Packages.anndata.dist
- python313Packages.awkward
- python313Packages.awkward-cpp
- python313Packages.awkward-cpp.dist
- python313Packages.awkward-pandas
- python313Packages.awkward-pandas.dist
- python313Packages.awkward.dist
- python313Packages.correctionlib
- python313Packages.correctionlib.dist
- python313Packages.dask-awkward
- python313Packages.dask-awkward.dist
- python313Packages.dask-histogram
- python313Packages.dask-histogram.dist
- python313Packages.mplhep
- python313Packages.mplhep.dist
- python313Packages.uproot
- python313Packages.uproot.dist

---

Error logs: `x86_64-linux`

python312Packages.dask-awkward
<pre>FAILED tests/test_core.py::test_getitem_zero_slice_tuple[rest0-where7] - KeyError: ('num-1e74dc252f6dbb7c2ebddb9554270abd', 2)
FAILED tests/test_core.py::test_getitem_zero_slice_tuple[rest0-where8] - KeyError: ('num-1e74dc252f6dbb7c2ebddb9554270abd', 2)
FAILED tests/test_core.py::test_getitem_zero_slice_tuple[rest0-where9] - KeyError: ('num-1e74dc252f6dbb7c2ebddb9554270abd', 2)
FAILED tests/test_core.py::test_getitem_zero_slice_tuple[rest0-where10] - KeyError: ('num-1e74dc252f6dbb7c2ebddb9554270abd', 2)
FAILED tests/test_core.py::test_getitem_zero_slice_tuple[rest0-where11] - KeyError: ('num-1e74dc252f6dbb7c2ebddb9554270abd', 2)
FAILED tests/test_core.py::test_getitem_zero_slice_tuple[rest1-where0] - KeyError: ('num-1e74dc252f6dbb7c2ebddb9554270abd', 2)
FAILED tests/test_core.py::test_getitem_zero_slice_tuple[rest1-where1] - KeyError: ('num-1e74dc252f6dbb7c2ebddb9554270abd', 2)
FAILED tests/test_core.py::test_getitem_zero_slice_tuple[rest1-where2] - KeyError: ('num-1e74dc252f6dbb7c2ebddb9554270abd', 2)
FAILED tests/test_core.py::test_getitem_zero_slice_tuple[rest1-where3] - KeyError: ('num-1e74dc252f6dbb7c2ebddb9554270abd', 2)
FAILED tests/test_core.py::test_getitem_zero_slice_tuple[rest1-where4] - KeyError: ('num-1e74dc252f6dbb7c2ebddb9554270abd', 2)
FAILED tests/test_core.py::test_getitem_zero_slice_tuple[rest1-where5] - KeyError: ('num-1e74dc252f6dbb7c2ebddb9554270abd', 2)
FAILED tests/test_core.py::test_getitem_zero_slice_tuple[rest1-where6] - KeyError: ('num-1e74dc252f6dbb7c2ebddb9554270abd', 2)
FAILED tests/test_core.py::test_getitem_zero_slice_tuple[rest1-where7] - KeyError: ('num-1e74dc252f6dbb7c2ebddb9554270abd', 2)
FAILED tests/test_core.py::test_getitem_zero_slice_tuple[rest1-where8] - KeyError: ('num-1e74dc252f6dbb7c2ebddb9554270abd', 2)
FAILED tests/test_core.py::test_getitem_zero_slice_tuple[rest1-where9] - KeyError: ('num-1e74dc252f6dbb7c2ebddb9554270abd', 2)
FAILED tests/test_core.py::test_getitem_zero_slice_tuple[rest1-where10] - KeyError: ('num-1e74dc252f6dbb7c2ebddb9554270abd', 2)
FAILED tests/test_core.py::test_getitem_zero_slice_tuple[rest1-where11] - KeyError: ('num-1e74dc252f6dbb7c2ebddb9554270abd', 2)
FAILED tests/test_getitem.py::test_single_int - KeyError: ('num-1e74dc252f6dbb7c2ebddb9554270abd', 2)
FAILED tests/test_getitem.py::test_length0_slice - KeyError: ('num-1e74dc252f6dbb7c2ebddb9554270abd', 2)
= 39 failed, 552 passed, 7 skipped, 4 deselected, 17 xfailed, 1 warning in 30.56s =</pre>

python313Packages.vector
<pre>tests/test_issues.py:53: AssertionError
=========================== short test summary info ============================
SKIPPED [1] tests/test_compute_features.py:45: could not import 'uncompyle6': No module named 'uncompyle6'
FAILED tests/compute/sympy/lorentz/test_deltaRapidityPhi.py::test_lorentz_object - assert sqrt((-0.5*log((nz + sqrt(nt**2 + nx**2 + ny**2 + nz**2))/(-nz + sqr...
FAILED tests/compute/sympy/lorentz/test_deltaRapidityPhi2.py::test_lorentz_sympy - assert (-0.5*log((nz + sqrt(nt**2 + nx**2 + ny**2 + nz**2))/(-nz + sqrt(nt*...
FAILED tests/compute/sympy/lorentz/test_gamma.py::test_xy_eta_t - assert t/sqrt(Abs(t**2 - (0.5 + 0.5*exp(-2*asinh(z/sqrt(x**2 + y**2))))**2*...
FAILED tests/compute/sympy/lorentz/test_gamma.py::test_xy_eta_tau - assert sqrt((0.5 + 0.5*exp(-2*asinh(z/sqrt(x**2 + y**2))))**2*(x**2 + y**2)...
FAILED tests/compute/sympy/lorentz/test_gamma.py::test_rhophi_eta_t - assert t/sqrt(Abs(rho**2*(0.5 + 0.5*exp(-2*asinh(z/rho)))**2*exp(2*asinh(z/...
FAILED tests/compute/sympy/lorentz/test_gamma.py::test_rhophi_eta_tau - assert sqrt(rho**2*(0.5 + 0.5*exp(-2*asinh(z/rho)))**2*exp(2*asinh(z/rho)) ...
FAILED tests/compute/sympy/lorentz/test_rapidity.py::test_rhophi_eta_tau - assert 0.5*log((z + sqrt(rho**2*(0.5 + 0.5*exp(-2*asinh(z/rho)))**2*exp(2*a...
FAILED tests/compute/sympy/lorentz/test_t.py::test_xy_eta_tau - assert sqrt((0.5 + 0.5*exp(-2*asinh(z/sqrt(x**2 + y**2))))**2*(x**2 + y**2)...
FAILED tests/compute/sympy/lorentz/test_t.py::test_rhophi_eta_tau - assert sqrt(rho**2*(0.5 + 0.5*exp(-2*asinh(z/rho)))**2*exp(2*asinh(z/rho)) ...
FAILED tests/compute/sympy/lorentz/test_t2.py::test_xy_eta_tau - assert (0.5 + 0.5*exp(-2*asinh(z/sqrt(x**2 + y**2))))**2*(x**2 + y**2)*exp(...
FAILED tests/compute/sympy/lorentz/test_t2.py::test_rhophi_eta_tau - assert rho**2*(0.5 + 0.5*exp(-2*asinh(z/rho)))**2*exp(2*asinh(z/rho)) + Abs...
FAILED tests/compute/sympy/lorentz/test_tau.py::test_xy_eta_t - assert sqrt(Abs(t**2 - (0.5 + 0.5*exp(-2*asinh(z/sqrt(x**2 + y**2))))**2*(x...
FAILED tests/compute/sympy/lorentz/test_tau2.py::test_xy_eta_t - assert t**2 - (0.5 + 0.5*exp(-2*asinh(z/sqrt(x**2 + y**2))))**2*(x**2 + y**...
FAILED tests/compute/sympy/lorentz/test_to_beta3.py::test_xy_eta_tau - assert x/sqrt((0.5 + 0.5*exp(-2*asinh(z/sqrt(x**2 + y**2))))**2*(x**2 + y**...
FAILED tests/compute/sympy/lorentz/test_to_beta3.py::test_rhophi_eta_tau - assert rho*cos(phi)/sqrt(rho**2*(0.5 + 0.5*exp(-2*asinh(z/sqrt(x**2 + y**2)...
FAILED tests/test_issues.py::test_issue_443 - assert array([2.]) == array([-2.])
============ 16 failed, 799 passed, 1 skipped in 153.16s (0:02:33) =============</pre>

---
### `aarch64-linux` (sandbox = true)

  :x: 12 packages failed to build:

- python312Packages.coffea
- python312Packages.coffea.dist
- python312Packages.fastjet
- python312Packages.fastjet.dist
- python312Packages.vector
- python312Packages.vector.dist
- python313Packages.coffea
- python313Packages.coffea.dist
- python313Packages.fastjet
- python313Packages.fastjet.dist
- python313Packages.vector
- python313Packages.vector.dist

  :white_check_mark: 36 packages built:

- python312Packages.anndata
- python312Packages.anndata.dist
- python312Packages.awkward
- python312Packages.awkward-cpp
- python312Packages.awkward-cpp.dist
- python312Packages.awkward-pandas
- python312Packages.awkward-pandas.dist
- python312Packages.awkward.dist
- python312Packages.correctionlib
- python312Packages.correctionlib.dist
- python312Packages.dask-awkward
- python312Packages.dask-awkward.dist
- python312Packages.dask-histogram
- python312Packages.dask-histogram.dist
- python312Packages.mplhep
- python312Packages.mplhep.dist
- python312Packages.uproot
- python312Packages.uproot.dist
- python313Packages.anndata
- python313Packages.anndata.dist
- python313Packages.awkward
- python313Packages.awkward-cpp
- python313Packages.awkward-cpp.dist
- python313Packages.awkward-pandas
- python313Packages.awkward-pandas.dist
- python313Packages.awkward.dist
- python313Packages.correctionlib
- python313Packages.correctionlib.dist
- python313Packages.dask-awkward
- python313Packages.dask-awkward.dist
- python313Packages.dask-histogram
- python313Packages.dask-histogram.dist
- python313Packages.mplhep
- python313Packages.mplhep.dist
- python313Packages.uproot
- python313Packages.uproot.dist

---

Error logs: `aarch64-linux`

python312Packages.vector
<pre>tests/test_issues.py:53: AssertionError
=========================== short test summary info ============================
SKIPPED [1] tests/test_compute_features.py:45: could not import 'uncompyle6': No module named 'uncompyle6'
FAILED tests/compute/sympy/lorentz/test_deltaRapidityPhi.py::test_lorentz_object - assert sqrt((-0.5*log((nz + sqrt(nt**2 + nx**2 + ny**2 + nz**2))/(-nz + sqr...
FAILED tests/compute/sympy/lorentz/test_deltaRapidityPhi2.py::test_lorentz_sympy - assert (-0.5*log((nz + sqrt(nt**2 + nx**2 + ny**2 + nz**2))/(-nz + sqrt(nt*...
FAILED tests/compute/sympy/lorentz/test_gamma.py::test_xy_eta_t - assert t/sqrt(Abs(t**2 - (0.5 + 0.5*exp(-2*asinh(z/sqrt(x**2 + y**2))))**2*...
FAILED tests/compute/sympy/lorentz/test_gamma.py::test_xy_eta_tau - assert sqrt((0.5 + 0.5*exp(-2*asinh(z/sqrt(x**2 + y**2))))**2*(x**2 + y**2)...
FAILED tests/compute/sympy/lorentz/test_gamma.py::test_rhophi_eta_t - assert t/sqrt(Abs(rho**2*(0.5 + 0.5*exp(-2*asinh(z/rho)))**2*exp(2*asinh(z/...
FAILED tests/compute/sympy/lorentz/test_gamma.py::test_rhophi_eta_tau - assert sqrt(rho**2*(0.5 + 0.5*exp(-2*asinh(z/rho)))**2*exp(2*asinh(z/rho)) ...
FAILED tests/compute/sympy/lorentz/test_rapidity.py::test_rhophi_eta_tau - assert 0.5*log((z + sqrt(rho**2*(0.5 + 0.5*exp(-2*asinh(z/rho)))**2*exp(2*a...
FAILED tests/compute/sympy/lorentz/test_t.py::test_xy_eta_tau - assert sqrt((0.5 + 0.5*exp(-2*asinh(z/sqrt(x**2 + y**2))))**2*(x**2 + y**2)...
FAILED tests/compute/sympy/lorentz/test_t.py::test_rhophi_eta_tau - assert sqrt(rho**2*(0.5 + 0.5*exp(-2*asinh(z/rho)))**2*exp(2*asinh(z/rho)) ...
FAILED tests/compute/sympy/lorentz/test_t2.py::test_xy_eta_tau - assert (0.5 + 0.5*exp(-2*asinh(z/sqrt(x**2 + y**2))))**2*(x**2 + y**2)*exp(...
FAILED tests/compute/sympy/lorentz/test_t2.py::test_rhophi_eta_tau - assert rho**2*(0.5 + 0.5*exp(-2*asinh(z/rho)))**2*exp(2*asinh(z/rho)) + Abs...
FAILED tests/compute/sympy/lorentz/test_tau.py::test_xy_eta_t - assert sqrt(Abs(t**2 - (0.5 + 0.5*exp(-2*asinh(z/sqrt(x**2 + y**2))))**2*(x...
FAILED tests/compute/sympy/lorentz/test_tau2.py::test_xy_eta_t - assert t**2 - (0.5 + 0.5*exp(-2*asinh(z/sqrt(x**2 + y**2))))**2*(x**2 + y**...
FAILED tests/compute/sympy/lorentz/test_to_beta3.py::test_xy_eta_tau - assert x/sqrt((0.5 + 0.5*exp(-2*asinh(z/sqrt(x**2 + y**2))))**2*(x**2 + y**...
FAILED tests/compute/sympy/lorentz/test_to_beta3.py::test_rhophi_eta_tau - assert rho*cos(phi)/sqrt(rho**2*(0.5 + 0.5*exp(-2*asinh(z/sqrt(x**2 + y**2)...
FAILED tests/test_issues.py::test_issue_443 - assert array([2.]) == array([-2.])
===== 16 failed, 796 passed, 1 skipped, 3 deselected in 117.58s (0:01:57) ======</pre>

python313Packages.vector
<pre>tests/test_issues.py:53: AssertionError
=========================== short test summary info ============================
SKIPPED [1] tests/test_compute_features.py:45: could not import 'uncompyle6': No module named 'uncompyle6'
FAILED tests/compute/sympy/lorentz/test_deltaRapidityPhi.py::test_lorentz_object - assert sqrt((-0.5*log((nz + sqrt(nt**2 + nx**2 + ny**2 + nz**2))/(-nz + sqr...
FAILED tests/compute/sympy/lorentz/test_deltaRapidityPhi2.py::test_lorentz_sympy - assert (-0.5*log((nz + sqrt(nt**2 + nx**2 + ny**2 + nz**2))/(-nz + sqrt(nt*...
FAILED tests/compute/sympy/lorentz/test_gamma.py::test_xy_eta_t - assert t/sqrt(Abs(t**2 - (0.5 + 0.5*exp(-2*asinh(z/sqrt(x**2 + y**2))))**2*...
FAILED tests/compute/sympy/lorentz/test_gamma.py::test_xy_eta_tau - assert sqrt((0.5 + 0.5*exp(-2*asinh(z/sqrt(x**2 + y**2))))**2*(x**2 + y**2)...
FAILED tests/compute/sympy/lorentz/test_gamma.py::test_rhophi_eta_t - assert t/sqrt(Abs(rho**2*(0.5 + 0.5*exp(-2*asinh(z/rho)))**2*exp(2*asinh(z/...
FAILED tests/compute/sympy/lorentz/test_gamma.py::test_rhophi_eta_tau - assert sqrt(rho**2*(0.5 + 0.5*exp(-2*asinh(z/rho)))**2*exp(2*asinh(z/rho)) ...
FAILED tests/compute/sympy/lorentz/test_rapidity.py::test_rhophi_eta_tau - assert 0.5*log((z + sqrt(rho**2*(0.5 + 0.5*exp(-2*asinh(z/rho)))**2*exp(2*a...
FAILED tests/compute/sympy/lorentz/test_t.py::test_xy_eta_tau - assert sqrt((0.5 + 0.5*exp(-2*asinh(z/sqrt(x**2 + y**2))))**2*(x**2 + y**2)...
FAILED tests/compute/sympy/lorentz/test_t.py::test_rhophi_eta_tau - assert sqrt(rho**2*(0.5 + 0.5*exp(-2*asinh(z/rho)))**2*exp(2*asinh(z/rho)) ...
FAILED tests/compute/sympy/lorentz/test_t2.py::test_xy_eta_tau - assert (0.5 + 0.5*exp(-2*asinh(z/sqrt(x**2 + y**2))))**2*(x**2 + y**2)*exp(...
FAILED tests/compute/sympy/lorentz/test_t2.py::test_rhophi_eta_tau - assert rho**2*(0.5 + 0.5*exp(-2*asinh(z/rho)))**2*exp(2*asinh(z/rho)) + Abs...
FAILED tests/compute/sympy/lorentz/test_tau.py::test_xy_eta_t - assert sqrt(Abs(t**2 - (0.5 + 0.5*exp(-2*asinh(z/sqrt(x**2 + y**2))))**2*(x...
FAILED tests/compute/sympy/lorentz/test_tau2.py::test_xy_eta_t - assert t**2 - (0.5 + 0.5*exp(-2*asinh(z/sqrt(x**2 + y**2))))**2*(x**2 + y**...
FAILED tests/compute/sympy/lorentz/test_to_beta3.py::test_xy_eta_tau - assert x/sqrt((0.5 + 0.5*exp(-2*asinh(z/sqrt(x**2 + y**2))))**2*(x**2 + y**...
FAILED tests/compute/sympy/lorentz/test_to_beta3.py::test_rhophi_eta_tau - assert rho*cos(phi)/sqrt(rho**2*(0.5 + 0.5*exp(-2*asinh(z/sqrt(x**2 + y**2)...
FAILED tests/test_issues.py::test_issue_443 - assert array([2.]) == array([-2.])
===== 16 failed, 796 passed, 1 skipped, 3 deselected in 196.78s (0:03:16) ======</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 12 packages failed to build:

- python312Packages.coffea
- python312Packages.coffea.dist
- python312Packages.fastjet
- python312Packages.fastjet.dist
- python312Packages.vector
- python312Packages.vector.dist
- python313Packages.coffea
- python313Packages.coffea.dist
- python313Packages.fastjet
- python313Packages.fastjet.dist
- python313Packages.vector
- python313Packages.vector.dist

  :white_check_mark: 32 packages built:

- python312Packages.awkward
- python312Packages.awkward-cpp
- python312Packages.awkward-cpp.dist
- python312Packages.awkward-pandas
- python312Packages.awkward-pandas.dist
- python312Packages.awkward.dist
- python312Packages.correctionlib
- python312Packages.correctionlib.dist
- python312Packages.dask-awkward
- python312Packages.dask-awkward.dist
- python312Packages.dask-histogram
- python312Packages.dask-histogram.dist
- python312Packages.mplhep
- python312Packages.mplhep.dist
- python312Packages.uproot
- python312Packages.uproot.dist
- python313Packages.awkward
- python313Packages.awkward-cpp
- python313Packages.awkward-cpp.dist
- python313Packages.awkward-pandas
- python313Packages.awkward-pandas.dist
- python313Packages.awkward.dist
- python313Packages.correctionlib
- python313Packages.correctionlib.dist
- python313Packages.dask-awkward
- python313Packages.dask-awkward.dist
- python313Packages.dask-histogram
- python313Packages.dask-histogram.dist
- python313Packages.mplhep
- python313Packages.mplhep.dist
- python313Packages.uproot
- python313Packages.uproot.dist

---

Error logs: `x86_64-darwin`

python312Packages.vector
<pre>tests/test_issues.py:53: AssertionError
=========================== short test summary info ============================
SKIPPED [1] tests/test_compute_features.py:45: could not import 'uncompyle6': No module named 'uncompyle6'
FAILED tests/compute/sympy/lorentz/test_deltaRapidityPhi.py::test_lorentz_object - assert sqrt((-0.5*log((nz + sqrt(nt**2 + nx**2 + ny**2 + nz**2))/(-nz + sqr...
FAILED tests/compute/sympy/lorentz/test_deltaRapidityPhi2.py::test_lorentz_sympy - assert (-0.5*log((nz + sqrt(nt**2 + nx**2 + ny**2 + nz**2))/(-nz + sqrt(nt*...
FAILED tests/compute/sympy/lorentz/test_gamma.py::test_xy_eta_t - assert t/sqrt(Abs(t**2 - (0.5 + 0.5*exp(-2*asinh(z/sqrt(x**2 + y**2))))**2*...
FAILED tests/compute/sympy/lorentz/test_gamma.py::test_xy_eta_tau - assert sqrt((0.5 + 0.5*exp(-2*asinh(z/sqrt(x**2 + y**2))))**2*(x**2 + y**2)...
FAILED tests/compute/sympy/lorentz/test_gamma.py::test_rhophi_eta_t - assert t/sqrt(Abs(rho**2*(0.5 + 0.5*exp(-2*asinh(z/rho)))**2*exp(2*asinh(z/...
FAILED tests/compute/sympy/lorentz/test_gamma.py::test_rhophi_eta_tau - assert sqrt(rho**2*(0.5 + 0.5*exp(-2*asinh(z/rho)))**2*exp(2*asinh(z/rho)) ...
FAILED tests/compute/sympy/lorentz/test_rapidity.py::test_rhophi_eta_tau - assert 0.5*log((z + sqrt(rho**2*(0.5 + 0.5*exp(-2*asinh(z/rho)))**2*exp(2*a...
FAILED tests/compute/sympy/lorentz/test_t.py::test_xy_eta_tau - assert sqrt((0.5 + 0.5*exp(-2*asinh(z/sqrt(x**2 + y**2))))**2*(x**2 + y**2)...
FAILED tests/compute/sympy/lorentz/test_t.py::test_rhophi_eta_tau - assert sqrt(rho**2*(0.5 + 0.5*exp(-2*asinh(z/rho)))**2*exp(2*asinh(z/rho)) ...
FAILED tests/compute/sympy/lorentz/test_t2.py::test_xy_eta_tau - assert (0.5 + 0.5*exp(-2*asinh(z/sqrt(x**2 + y**2))))**2*(x**2 + y**2)*exp(...
FAILED tests/compute/sympy/lorentz/test_t2.py::test_rhophi_eta_tau - assert rho**2*(0.5 + 0.5*exp(-2*asinh(z/rho)))**2*exp(2*asinh(z/rho)) + Abs...
FAILED tests/compute/sympy/lorentz/test_tau.py::test_xy_eta_t - assert sqrt(Abs(t**2 - (0.5 + 0.5*exp(-2*asinh(z/sqrt(x**2 + y**2))))**2*(x...
FAILED tests/compute/sympy/lorentz/test_tau2.py::test_xy_eta_t - assert t**2 - (0.5 + 0.5*exp(-2*asinh(z/sqrt(x**2 + y**2))))**2*(x**2 + y**...
FAILED tests/compute/sympy/lorentz/test_to_beta3.py::test_xy_eta_tau - assert x/sqrt((0.5 + 0.5*exp(-2*asinh(z/sqrt(x**2 + y**2))))**2*(x**2 + y**...
FAILED tests/compute/sympy/lorentz/test_to_beta3.py::test_rhophi_eta_tau - assert rho*cos(phi)/sqrt(rho**2*(0.5 + 0.5*exp(-2*asinh(z/sqrt(x**2 + y**2)...
FAILED tests/test_issues.py::test_issue_443 - assert array([2.]) == array([-2.])
===== 16 failed, 798 passed, 1 skipped, 1 deselected in 261.33s (0:04:21) ======</pre>

python313Packages.vector
<pre>tests/test_issues.py:53: AssertionError
=========================== short test summary info ============================
SKIPPED [1] tests/test_compute_features.py:45: could not import 'uncompyle6': No module named 'uncompyle6'
FAILED tests/compute/sympy/lorentz/test_deltaRapidityPhi.py::test_lorentz_object - assert sqrt((-0.5*log((nz + sqrt(nt**2 + nx**2 + ny**2 + nz**2))/(-nz + sqr...
FAILED tests/compute/sympy/lorentz/test_deltaRapidityPhi2.py::test_lorentz_sympy - assert (-0.5*log((nz + sqrt(nt**2 + nx**2 + ny**2 + nz**2))/(-nz + sqrt(nt*...
FAILED tests/compute/sympy/lorentz/test_gamma.py::test_xy_eta_t - assert t/sqrt(Abs(t**2 - (0.5 + 0.5*exp(-2*asinh(z/sqrt(x**2 + y**2))))**2*...
FAILED tests/compute/sympy/lorentz/test_gamma.py::test_xy_eta_tau - assert sqrt((0.5 + 0.5*exp(-2*asinh(z/sqrt(x**2 + y**2))))**2*(x**2 + y**2)...
FAILED tests/compute/sympy/lorentz/test_gamma.py::test_rhophi_eta_t - assert t/sqrt(Abs(rho**2*(0.5 + 0.5*exp(-2*asinh(z/rho)))**2*exp(2*asinh(z/...
FAILED tests/compute/sympy/lorentz/test_gamma.py::test_rhophi_eta_tau - assert sqrt(rho**2*(0.5 + 0.5*exp(-2*asinh(z/rho)))**2*exp(2*asinh(z/rho)) ...
FAILED tests/compute/sympy/lorentz/test_rapidity.py::test_rhophi_eta_tau - assert 0.5*log((z + sqrt(rho**2*(0.5 + 0.5*exp(-2*asinh(z/rho)))**2*exp(2*a...
FAILED tests/compute/sympy/lorentz/test_t.py::test_xy_eta_tau - assert sqrt((0.5 + 0.5*exp(-2*asinh(z/sqrt(x**2 + y**2))))**2*(x**2 + y**2)...
FAILED tests/compute/sympy/lorentz/test_t.py::test_rhophi_eta_tau - assert sqrt(rho**2*(0.5 + 0.5*exp(-2*asinh(z/rho)))**2*exp(2*asinh(z/rho)) ...
FAILED tests/compute/sympy/lorentz/test_t2.py::test_xy_eta_tau - assert (0.5 + 0.5*exp(-2*asinh(z/sqrt(x**2 + y**2))))**2*(x**2 + y**2)*exp(...
FAILED tests/compute/sympy/lorentz/test_t2.py::test_rhophi_eta_tau - assert rho**2*(0.5 + 0.5*exp(-2*asinh(z/rho)))**2*exp(2*asinh(z/rho)) + Abs...
FAILED tests/compute/sympy/lorentz/test_tau.py::test_xy_eta_t - assert sqrt(Abs(t**2 - (0.5 + 0.5*exp(-2*asinh(z/sqrt(x**2 + y**2))))**2*(x...
FAILED tests/compute/sympy/lorentz/test_tau2.py::test_xy_eta_t - assert t**2 - (0.5 + 0.5*exp(-2*asinh(z/sqrt(x**2 + y**2))))**2*(x**2 + y**...
FAILED tests/compute/sympy/lorentz/test_to_beta3.py::test_xy_eta_tau - assert x/sqrt((0.5 + 0.5*exp(-2*asinh(z/sqrt(x**2 + y**2))))**2*(x**2 + y**...
FAILED tests/compute/sympy/lorentz/test_to_beta3.py::test_rhophi_eta_tau - assert rho*cos(phi)/sqrt(rho**2*(0.5 + 0.5*exp(-2*asinh(z/sqrt(x**2 + y**2)...
FAILED tests/test_issues.py::test_issue_443 - assert array([2.]) == array([-2.])
===== 16 failed, 798 passed, 1 skipped, 1 deselected in 256.40s (0:04:16) ======</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 12 packages failed to build:

- python312Packages.coffea
- python312Packages.coffea.dist
- python312Packages.fastjet
- python312Packages.fastjet.dist
- python312Packages.vector
- python312Packages.vector.dist
- python313Packages.coffea
- python313Packages.coffea.dist
- python313Packages.fastjet
- python313Packages.fastjet.dist
- python313Packages.vector
- python313Packages.vector.dist

  :white_check_mark: 36 packages built:

- python312Packages.anndata
- python312Packages.anndata.dist
- python312Packages.awkward
- python312Packages.awkward-cpp
- python312Packages.awkward-cpp.dist
- python312Packages.awkward-pandas
- python312Packages.awkward-pandas.dist
- python312Packages.awkward.dist
- python312Packages.correctionlib
- python312Packages.correctionlib.dist
- python312Packages.dask-awkward
- python312Packages.dask-awkward.dist
- python312Packages.dask-histogram
- python312Packages.dask-histogram.dist
- python312Packages.mplhep
- python312Packages.mplhep.dist
- python312Packages.uproot
- python312Packages.uproot.dist
- python313Packages.anndata
- python313Packages.anndata.dist
- python313Packages.awkward
- python313Packages.awkward-cpp
- python313Packages.awkward-cpp.dist
- python313Packages.awkward-pandas
- python313Packages.awkward-pandas.dist
- python313Packages.awkward.dist
- python313Packages.correctionlib
- python313Packages.correctionlib.dist
- python313Packages.dask-awkward
- python313Packages.dask-awkward.dist
- python313Packages.dask-histogram
- python313Packages.dask-histogram.dist
- python313Packages.mplhep
- python313Packages.mplhep.dist
- python313Packages.uproot
- python313Packages.uproot.dist

---

Error logs: `aarch64-darwin`

python312Packages.vector
<pre>tests/test_issues.py:53: AssertionError
=========================== short test summary info ============================
SKIPPED [1] tests/test_compute_features.py:45: could not import 'uncompyle6': No module named 'uncompyle6'
FAILED tests/compute/sympy/lorentz/test_deltaRapidityPhi.py::test_lorentz_object - assert sqrt((-0.5*log((nz + sqrt(nt**2 + nx**2 + ny**2 + nz**2))/(-nz + sqr...
FAILED tests/compute/sympy/lorentz/test_deltaRapidityPhi2.py::test_lorentz_sympy - assert (-0.5*log((nz + sqrt(nt**2 + nx**2 + ny**2 + nz**2))/(-nz + sqrt(nt*...
FAILED tests/compute/sympy/lorentz/test_gamma.py::test_xy_eta_t - assert t/sqrt(Abs(t**2 - (0.5 + 0.5*exp(-2*asinh(z/sqrt(x**2 + y**2))))**2*...
FAILED tests/compute/sympy/lorentz/test_gamma.py::test_xy_eta_tau - assert sqrt((0.5 + 0.5*exp(-2*asinh(z/sqrt(x**2 + y**2))))**2*(x**2 + y**2)...
FAILED tests/compute/sympy/lorentz/test_gamma.py::test_rhophi_eta_t - assert t/sqrt(Abs(rho**2*(0.5 + 0.5*exp(-2*asinh(z/rho)))**2*exp(2*asinh(z/...
FAILED tests/compute/sympy/lorentz/test_gamma.py::test_rhophi_eta_tau - assert sqrt(rho**2*(0.5 + 0.5*exp(-2*asinh(z/rho)))**2*exp(2*asinh(z/rho)) ...
FAILED tests/compute/sympy/lorentz/test_rapidity.py::test_rhophi_eta_tau - assert 0.5*log((z + sqrt(rho**2*(0.5 + 0.5*exp(-2*asinh(z/rho)))**2*exp(2*a...
FAILED tests/compute/sympy/lorentz/test_t.py::test_xy_eta_tau - assert sqrt((0.5 + 0.5*exp(-2*asinh(z/sqrt(x**2 + y**2))))**2*(x**2 + y**2)...
FAILED tests/compute/sympy/lorentz/test_t.py::test_rhophi_eta_tau - assert sqrt(rho**2*(0.5 + 0.5*exp(-2*asinh(z/rho)))**2*exp(2*asinh(z/rho)) ...
FAILED tests/compute/sympy/lorentz/test_t2.py::test_xy_eta_tau - assert (0.5 + 0.5*exp(-2*asinh(z/sqrt(x**2 + y**2))))**2*(x**2 + y**2)*exp(...
FAILED tests/compute/sympy/lorentz/test_t2.py::test_rhophi_eta_tau - assert rho**2*(0.5 + 0.5*exp(-2*asinh(z/rho)))**2*exp(2*asinh(z/rho)) + Abs...
FAILED tests/compute/sympy/lorentz/test_tau.py::test_xy_eta_t - assert sqrt(Abs(t**2 - (0.5 + 0.5*exp(-2*asinh(z/sqrt(x**2 + y**2))))**2*(x...
FAILED tests/compute/sympy/lorentz/test_tau2.py::test_xy_eta_t - assert t**2 - (0.5 + 0.5*exp(-2*asinh(z/sqrt(x**2 + y**2))))**2*(x**2 + y**...
FAILED tests/compute/sympy/lorentz/test_to_beta3.py::test_xy_eta_tau - assert x/sqrt((0.5 + 0.5*exp(-2*asinh(z/sqrt(x**2 + y**2))))**2*(x**2 + y**...
FAILED tests/compute/sympy/lorentz/test_to_beta3.py::test_rhophi_eta_tau - assert rho*cos(phi)/sqrt(rho**2*(0.5 + 0.5*exp(-2*asinh(z/sqrt(x**2 + y**2)...
FAILED tests/test_issues.py::test_issue_443 - assert array([2.]) == array([-2.])
============ 16 failed, 799 passed, 1 skipped in 137.47s (0:02:17) =============</pre>

python313Packages.vector
<pre>tests/test_issues.py:53: AssertionError
=========================== short test summary info ============================
SKIPPED [1] tests/test_compute_features.py:45: could not import 'uncompyle6': No module named 'uncompyle6'
FAILED tests/compute/sympy/lorentz/test_deltaRapidityPhi.py::test_lorentz_object - assert sqrt((-0.5*log((nz + sqrt(nt**2 + nx**2 + ny**2 + nz**2))/(-nz + sqr...
FAILED tests/compute/sympy/lorentz/test_deltaRapidityPhi2.py::test_lorentz_sympy - assert (-0.5*log((nz + sqrt(nt**2 + nx**2 + ny**2 + nz**2))/(-nz + sqrt(nt*...
FAILED tests/compute/sympy/lorentz/test_gamma.py::test_xy_eta_t - assert t/sqrt(Abs(t**2 - (0.5 + 0.5*exp(-2*asinh(z/sqrt(x**2 + y**2))))**2*...
FAILED tests/compute/sympy/lorentz/test_gamma.py::test_xy_eta_tau - assert sqrt((0.5 + 0.5*exp(-2*asinh(z/sqrt(x**2 + y**2))))**2*(x**2 + y**2)...
FAILED tests/compute/sympy/lorentz/test_gamma.py::test_rhophi_eta_t - assert t/sqrt(Abs(rho**2*(0.5 + 0.5*exp(-2*asinh(z/rho)))**2*exp(2*asinh(z/...
FAILED tests/compute/sympy/lorentz/test_gamma.py::test_rhophi_eta_tau - assert sqrt(rho**2*(0.5 + 0.5*exp(-2*asinh(z/rho)))**2*exp(2*asinh(z/rho)) ...
FAILED tests/compute/sympy/lorentz/test_rapidity.py::test_rhophi_eta_tau - assert 0.5*log((z + sqrt(rho**2*(0.5 + 0.5*exp(-2*asinh(z/rho)))**2*exp(2*a...
FAILED tests/compute/sympy/lorentz/test_t.py::test_xy_eta_tau - assert sqrt((0.5 + 0.5*exp(-2*asinh(z/sqrt(x**2 + y**2))))**2*(x**2 + y**2)...
FAILED tests/compute/sympy/lorentz/test_t.py::test_rhophi_eta_tau - assert sqrt(rho**2*(0.5 + 0.5*exp(-2*asinh(z/rho)))**2*exp(2*asinh(z/rho)) ...
FAILED tests/compute/sympy/lorentz/test_t2.py::test_xy_eta_tau - assert (0.5 + 0.5*exp(-2*asinh(z/sqrt(x**2 + y**2))))**2*(x**2 + y**2)*exp(...
FAILED tests/compute/sympy/lorentz/test_t2.py::test_rhophi_eta_tau - assert rho**2*(0.5 + 0.5*exp(-2*asinh(z/rho)))**2*exp(2*asinh(z/rho)) + Abs...
FAILED tests/compute/sympy/lorentz/test_tau.py::test_xy_eta_t - assert sqrt(Abs(t**2 - (0.5 + 0.5*exp(-2*asinh(z/sqrt(x**2 + y**2))))**2*(x...
FAILED tests/compute/sympy/lorentz/test_tau2.py::test_xy_eta_t - assert t**2 - (0.5 + 0.5*exp(-2*asinh(z/sqrt(x**2 + y**2))))**2*(x**2 + y**...
FAILED tests/compute/sympy/lorentz/test_to_beta3.py::test_xy_eta_tau - assert x/sqrt((0.5 + 0.5*exp(-2*asinh(z/sqrt(x**2 + y**2))))**2*(x**2 + y**...
FAILED tests/compute/sympy/lorentz/test_to_beta3.py::test_rhophi_eta_tau - assert rho*cos(phi)/sqrt(rho**2*(0.5 + 0.5*exp(-2*asinh(z/sqrt(x**2 + y**2)...
FAILED tests/test_issues.py::test_issue_443 - assert array([2.]) == array([-2.])
============ 16 failed, 799 passed, 1 skipped in 129.73s (0:02:09) =============</pre>
