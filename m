From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.ase: fix build
Date: Sat, 05 Jul 2025 00:11:39 +0000
Message-ID: <420916.c3037459898@nixpkgs.nixlore.dev>
In-Reply-To: <420916@nixpkgs.nixlore.dev>
References: <420916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420916#issuecomment-3037459898
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 420916`

Logs: https://github.com/GaetanLepage/nixpkgs-review-gha/actions/runs/16082062339

---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 40 packages built:

- molbar (python313Packages.molbar)
- molbar.dist (python313Packages.molbar.dist)
- python312Packages.ase
- python312Packages.ase.dist
- python312Packages.boltztrap2
- python312Packages.boltztrap2.dist
- python312Packages.dscribe
- python312Packages.dscribe.dist
- python312Packages.gpaw
- python312Packages.gpaw.dist
- python312Packages.molbar
- python312Packages.molbar.dist
- python312Packages.nglview
- python312Packages.nglview.dist
- python312Packages.pymatgen
- python312Packages.pymatgen.dist
- python312Packages.pyscf
- python312Packages.pyscf.dist
- python312Packages.qcengine
- python312Packages.qcengine.dist
- python312Packages.simple-dftd3
- python312Packages.simple-dftd3.dist
- python312Packages.sumo
- python312Packages.sumo.dist
- python313Packages.ase
- python313Packages.ase.dist
- python313Packages.boltztrap2
- python313Packages.boltztrap2.dist
- python313Packages.dscribe
- python313Packages.dscribe.dist
- python313Packages.gpaw
- python313Packages.gpaw.dist
- python313Packages.nglview
- python313Packages.nglview.dist
- python313Packages.pyscf
- python313Packages.pyscf.dist
- python313Packages.qcengine
- python313Packages.qcengine.dist
- python313Packages.simple-dftd3
- python313Packages.simple-dftd3.dist

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 32 packages built:

- molbar (python313Packages.molbar)
- molbar.dist (python313Packages.molbar.dist)
- python312Packages.ase
- python312Packages.ase.dist
- python312Packages.boltztrap2
- python312Packages.boltztrap2.dist
- python312Packages.dscribe
- python312Packages.dscribe.dist
- python312Packages.gpaw
- python312Packages.gpaw.dist
- python312Packages.molbar
- python312Packages.molbar.dist
- python312Packages.nglview
- python312Packages.nglview.dist
- python312Packages.pymatgen
- python312Packages.pymatgen.dist
- python312Packages.qcengine
- python312Packages.qcengine.dist
- python312Packages.sumo
- python312Packages.sumo.dist
- python313Packages.ase
- python313Packages.ase.dist
- python313Packages.boltztrap2
- python313Packages.boltztrap2.dist
- python313Packages.dscribe
- python313Packages.dscribe.dist
- python313Packages.gpaw
- python313Packages.gpaw.dist
- python313Packages.nglview
- python313Packages.nglview.dist
- python313Packages.qcengine
- python313Packages.qcengine.dist

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 28 packages built:

- molbar (python313Packages.molbar)
- molbar.dist (python313Packages.molbar.dist)
- python312Packages.ase
- python312Packages.ase.dist
- python312Packages.boltztrap2
- python312Packages.boltztrap2.dist
- python312Packages.dscribe
- python312Packages.dscribe.dist
- python312Packages.molbar
- python312Packages.molbar.dist
- python312Packages.nglview
- python312Packages.nglview.dist
- python312Packages.pymatgen
- python312Packages.pymatgen.dist
- python312Packages.pyscf
- python312Packages.pyscf.dist
- python312Packages.sumo
- python312Packages.sumo.dist
- python313Packages.ase
- python313Packages.ase.dist
- python313Packages.boltztrap2
- python313Packages.boltztrap2.dist
- python313Packages.dscribe
- python313Packages.dscribe.dist
- python313Packages.nglview
- python313Packages.nglview.dist
- python313Packages.pyscf
- python313Packages.pyscf.dist

---
### `aarch64-darwin` (sandbox = true)

  :x: 8 packages failed to build:

- python312Packages.gpaw
- python312Packages.gpaw.dist
- python312Packages.pyscf
- python312Packages.pyscf.dist
- python313Packages.gpaw
- python313Packages.gpaw.dist
- python313Packages.pyscf
- python313Packages.pyscf.dist

  :white_check_mark: 24 packages built:

- molbar (python313Packages.molbar)
- molbar.dist (python313Packages.molbar.dist)
- python312Packages.ase
- python312Packages.ase.dist
- python312Packages.boltztrap2
- python312Packages.boltztrap2.dist
- python312Packages.dscribe
- python312Packages.dscribe.dist
- python312Packages.molbar
- python312Packages.molbar.dist
- python312Packages.nglview
- python312Packages.nglview.dist
- python312Packages.pymatgen
- python312Packages.pymatgen.dist
- python312Packages.sumo
- python312Packages.sumo.dist
- python313Packages.ase
- python313Packages.ase.dist
- python313Packages.boltztrap2
- python313Packages.boltztrap2.dist
- python313Packages.dscribe
- python313Packages.dscribe.dist
- python313Packages.nglview
- python313Packages.nglview.dist

---

Error logs: `aarch64-darwin`

python312Packages.gpaw
<pre>ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.1/lib'
ld: warning: directory not found for option '-L/nix/store/gsbyj7v3rzg441j8wrqgilijg9sz0g90-tzdata-2025b/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.25-lib/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.2p13/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-39/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.5/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.4.1/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.50.1/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.1/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.1/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.1/lib'
ld: warning: directory not found for option '-L/nix/store/gsbyj7v3rzg441j8wrqgilijg9sz0g90-tzdata-2025b/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.25-lib/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.2p13/lib'
ld: unknown option: -rpath=/nix/store/hyrnwk5m63jld5nk082mpas4xkcwr8yl-libxc-6.2.2//lib
clang: error: linker command failed with exit code 1 (use -v to see invocation)
error: command '/nix/store/5xcm9yg78vmrlihynm05m9wsnb4lnndi-openmpi-5.0.6-dev/bin/mpicc' failed with exit code 1</pre>

python312Packages.pyscf
<pre>  /private/tmp/nix-build-python3.12-pyscf-2.9.0.drv-0/source/pyscf/solvent/test/test_ddcosmo.py:304: DeprecationWarning: `scipy.special.sph_harm` is deprecated as of SciPy 1.15.0 and will be removed in SciPy 1.17.0. Please use `scipy.special.sph_harm_y` instead.
    ylm[l] = scipy.special.sph_harm(0, l, theta, varphi).real

pyscf/solvent/test/test_ddcosmo.py: 2100 warnings
  /private/tmp/nix-build-python3.12-pyscf-2.9.0.drv-0/source/pyscf/solvent/test/test_ddcosmo.py:306: DeprecationWarning: `scipy.special.sph_harm` is deprecated as of SciPy 1.15.0 and will be removed in SciPy 1.17.0. Please use `scipy.special.sph_harm_y` instead.
    f1 = scipy.special.sph_harm(-m, l, theta, varphi)

pyscf/solvent/test/test_ddcosmo.py: 2100 warnings
  /private/tmp/nix-build-python3.12-pyscf-2.9.0.drv-0/source/pyscf/solvent/test/test_ddcosmo.py:307: DeprecationWarning: `scipy.special.sph_harm` is deprecated as of SciPy 1.15.0 and will be removed in SciPy 1.17.0. Please use `scipy.special.sph_harm_y` instead.
    f2 = scipy.special.sph_harm( m, l, theta, varphi)

pyscf/tools/test/test_fcidump.py::KnownValues::test_to_scf_with_symmetry
  /private/tmp/nix-build-python3.12-pyscf-2.9.0.drv-0/source/pyscf/lib/misc.py:648: UserWarning: method set() only supports keyword arguments.
  Arguments <pyscf.gto.mole.Mole object at 0x11f7b0890> are ignored.
    warnings.warn('method set() only supports keyword arguments.\n'

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED pyscf/grad/test/test_hf.py::KnownValues::test_rks_scanner - numpy.linalg.LinAlgError: Internal Error.
= 1 failed, 2417 passed, 47 skipped, 327 deselected, 145797 warnings in 1291.75s (0:21:31) =</pre>

python313Packages.pyscf
<pre>  /private/tmp/nix-build-python3.13-pyscf-2.9.0.drv-0/source/pyscf/solvent/test/test_ddcosmo.py:304: DeprecationWarning: `scipy.special.sph_harm` is deprecated as of SciPy 1.15.0 and will be removed in SciPy 1.17.0. Please use `scipy.special.sph_harm_y` instead.
    ylm[l] = scipy.special.sph_harm(0, l, theta, varphi).real

pyscf/solvent/test/test_ddcosmo.py: 2100 warnings
  /private/tmp/nix-build-python3.13-pyscf-2.9.0.drv-0/source/pyscf/solvent/test/test_ddcosmo.py:306: DeprecationWarning: `scipy.special.sph_harm` is deprecated as of SciPy 1.15.0 and will be removed in SciPy 1.17.0. Please use `scipy.special.sph_harm_y` instead.
    f1 = scipy.special.sph_harm(-m, l, theta, varphi)

pyscf/solvent/test/test_ddcosmo.py: 2100 warnings
  /private/tmp/nix-build-python3.13-pyscf-2.9.0.drv-0/source/pyscf/solvent/test/test_ddcosmo.py:307: DeprecationWarning: `scipy.special.sph_harm` is deprecated as of SciPy 1.15.0 and will be removed in SciPy 1.17.0. Please use `scipy.special.sph_harm_y` instead.
    f2 = scipy.special.sph_harm( m, l, theta, varphi)

pyscf/tools/test/test_fcidump.py::KnownValues::test_to_scf_with_symmetry
  /private/tmp/nix-build-python3.13-pyscf-2.9.0.drv-0/source/pyscf/lib/misc.py:648: UserWarning: method set() only supports keyword arguments.
  Arguments <pyscf.gto.mole.Mole object at 0x1178e0190> are ignored.
    warnings.warn('method set() only supports keyword arguments.\n'

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED pyscf/grad/test/test_hf.py::KnownValues::test_rks_scanner - numpy.linalg.LinAlgError: Internal Error.
= 1 failed, 2417 passed, 47 skipped, 327 deselected, 145797 warnings in 1479.29s (0:24:39) =</pre>
