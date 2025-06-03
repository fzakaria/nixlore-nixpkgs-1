From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pytensor: 2.31.2 -> 2.31.3
Date: Tue, 03 Jun 2025 15:59:04 +0000
Message-ID: <413249.c2936103450@nixpkgs.nixlore.dev>
In-Reply-To: <413249@nixpkgs.nixlore.dev>
References: <413249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413249#issuecomment-2936103450
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 413249`
Commit: `5d26860f94ee8458bd013938991b4cceb4d85249`

---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- python312Packages.bambi
- python312Packages.bambi.dist
- python312Packages.nutpie
- python312Packages.nutpie.dist
- python312Packages.pymc
- python312Packages.pymc.dist
- python312Packages.pytensor
- python312Packages.pytensor.dist

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- python312Packages.bambi
- python312Packages.bambi.dist
- python312Packages.nutpie
- python312Packages.nutpie.dist
- python312Packages.pymc
- python312Packages.pymc.dist
- python312Packages.pytensor
- python312Packages.pytensor.dist

---
### `aarch64-darwin`

  :x: 8 packages failed to build:

- python312Packages.bambi
- python312Packages.bambi.dist
- python312Packages.nutpie
- python312Packages.nutpie.dist
- python312Packages.pymc
- python312Packages.pymc.dist
- python312Packages.pytensor
- python312Packages.pytensor.dist

---

Error logs: `aarch64-darwin`

python312Packages.pytensor
<pre>2.07s call     tests/link/numba/test_scan.py::test_scan_multiple_none_output
2.07s call     tests/compile/function/test_pfunc.py::TestPfunc::test_doc
1.92s call     tests/link/numba/test_random.py::test_aligned_RandomVariable[<function permutation at 0x14b1e2480>-[(<Matrix(float64, shape=(?, ?))>, array([[1., 0., 0., 0., 0.],\n       [0., 1., 0., 0., 0.],\n       [0., 0., 1., 0., 0.],\n       [0., 0., 0., 1., 0.],\n       [0., 0., 0., 0., 1.]]))]-()]
1.90s call     tests/test_rop.py::TestRopLop::test_join
1.86s call     tests/link/numba/test_slinalg.py::TestSolves::test_solve[tridiagonal-b_vec-no_overwrite-lower=True]
1.84s call     tests/link/numba/test_slinalg.py::TestSolves::test_solve[tridiagonal-b_matrix-no_overwrite-lower=True]
1.79s call     tests/test_rop.py::TestRopLop::test_elemwise1
1.77s call     tests/scalar/test_math.py::test_scalarloop_grad_mixed_dtypes[op2-scalar_loop_grads2]
1.77s call     tests/link/numba/test_scan.py::TestScanMITSOTBuffer::test_mit_sot_buffer[1-False]
1.75s call     tests/link/numba/test_scan.py::test_scan_while
1.73s call     tests/link/numba/test_slinalg.py::test_lu_solve[b_vec-no_overwrite-trans = True]
1.71s call     tests/link/test_vm.py::test_speed_lazy[linker0]
1.68s call     tests/link/numba/test_scan.py::TestScanSITSOTBuffer::test_sit_sot_buffer_benchmark[512-2-aligned]
1.68s call     tests/sparse/test_basic.py::TestCsm::test_csm_sparser
1.66s call     tests/compile/test_debugmode.py::TestViewMap::test_aliased_outputs_bad
=========================== short test summary info ============================
FAILED tests/link/jax/test_random.py::test_size_implied_by_broadcasted_parameters[<lambda>0] - pytensor.link.c.exceptions.CompileError: Compilation failed (return status=1):
FAILED tests/link/jax/test_random.py::test_size_implied_by_broadcasted_parameters[<lambda>1] - pytensor.link.c.exceptions.CompileError: Compilation failed (return status=1):
FAILED tests/link/jax/test_random.py::test_size_implied_by_broadcasted_parameters[<lambda>2] - pytensor.link.c.exceptions.CompileError: Compilation failed (return status=1):
= 3 failed, 1782 passed, 105 skipped, 362 deselected, 25 xfailed, 134 warnings in 587.25s (0:09:47) =</pre>
