From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.awkward: 2.8.4 -> 2.8.5
Date: Fri, 04 Jul 2025 10:20:35 +0000
Message-ID: <422360.c3035395539@nixpkgs.nixlore.dev>
In-Reply-To: <422360@nixpkgs.nixlore.dev>
References: <422360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422360#issuecomment-3035395539
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 422360`
Commit: `f47a70093a57993ee7f5eb90f5272d4cfece5b79`

---
### `x86_64-linux`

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

Error logs: `x86_64-linux`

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
============ 16 failed, 799 passed, 1 skipped in 109.39s (0:01:49) =============</pre>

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
============ 16 failed, 799 passed, 1 skipped in 146.09s (0:02:26) =============</pre>
