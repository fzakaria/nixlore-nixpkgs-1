From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.fastjet: re-init at 3.4.2.1
Date: Sat, 04 Jan 2025 17:15:11 +0000
Message-ID: <370858.c2571359415@nixpkgs.nixlore.dev>
In-Reply-To: <370858@nixpkgs.nixlore.dev>
References: <370858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370858#issuecomment-2571359415
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Logs
```
error: builder for '/nix/store/5wkc1x20w39h2fgas5b714di9xxsmq92-python3.12-awkward-2.7.2.drv' failed with exit code 1;
       last 25 log lines:
       > SKIPPED [1] tests/test_3292_to_tensorflow_from_tensorflow.py:13: could not import 'tensorflow': No module named 'tensorflow'
       > SKIPPED [1] tests/test_0652_tests_of_complex_numbers.py:220: Remember to implement sorting for complex numbers.
       > SKIPPED [1] tests/test_0115_generic_reducer_operation.py:1211: I can't think of a canonical UnionArray (non-mergeable contents) that can be used in a reducer
       > SKIPPED [1] tests/test_1072_sort.py:716: I can't think of a canonical UnionArray (non-mergeable contents) that can be used in sorting
       > SKIPPED [1] tests/test_1072_sort.py:741: I can't think of a canonical UnionArray (non-mergeable contents) that can be used in sorting
       > SKIPPED [1] tests/test_1672_broadcast_parameters.py:11: string broadcasting is broken
       > SKIPPED [1] tests/test_1672_broadcast_parameters.py:25: string broadcasting is broken
       > SKIPPED [1] tests/test_1672_broadcast_parameters.py:39: string broadcasting is broken
       > SKIPPED [1] tests/test_1672_broadcast_parameters.py:57: string broadcasting is broken
       > SKIPPED [4] tests/test_1440_start_v2_to_parquet.py:224: Categorical arrays can't roundtrip through Parquet due to ARROW-14525
       > SKIPPED [1] tests/test_2297_common_backend.py:58: could not import 'ROOT': No module named 'ROOT'
       > SKIPPED [1] tests/test_1764_jax_jacobian.py:16: Jacobian support not implemented
       > SKIPPED [2] tests/test_2793_nep_50_gradual_support.py:44: NumPy >= 1.24.0 has NEP-50 support
       > SKIPPED [1] tests/test_2799_numba_ufunc_resolution.py:39: Numba has NEP-50 support
       > FAILED tests/test_1447_jax_autodiff_slices_ufuncs.py::test_regular_array_4 - jax.errors.UnexpectedTracerError: Encountered an unexpected tracer. A funct...
       > FAILED tests/test_1447_jax_autodiff_slices_ufuncs.py::test_regular_array_5 - jax.errors.UnexpectedTracerError: Encountered an unexpected tracer. A funct...
       > FAILED tests/test_1447_jax_autodiff_slices_ufuncs.py::test_regular_array_2 - jax.errors.UnexpectedTracerError: Encountered an unexpected tracer. A funct...
       > FAILED tests/test_1447_jax_autodiff_slices_ufuncs.py::test_recordarray_4 - jax.errors.UnexpectedTracerError: Encountered an unexpected tracer. A funct...
       > FAILED tests/test_1447_jax_autodiff_slices_ufuncs.py::test_recordarray_5 - jax.errors.UnexpectedTracerError: Encountered an unexpected tracer. A funct...
       > FAILED tests/test_1447_jax_autodiff_slices_ufuncs.py::test_recordarray_6 - jax.errors.UnexpectedTracerError: Encountered an unexpected tracer. A funct...
       > FAILED tests/test_1490_jax_reducers_combinations.py::test_reducer[min-0] - jax.errors.UnexpectedTracerError: Encountered an unexpected tracer. A funct...
       > FAILED tests/test_1490_jax_reducers_combinations.py::test_reducer[min-1] - jax.errors.UnexpectedTracerError: Encountered an unexpected tracer. A funct...
       > FAILED tests/test_1490_jax_reducers_combinations.py::test_reducer[max-0] - jax.errors.UnexpectedTracerError: Encountered an unexpected tracer. A funct...
       > FAILED tests/test_1490_jax_reducers_combinations.py::test_reducer[max-1] - jax.errors.UnexpectedTracerError: Encountered an unexpected tracer. A funct...
       > ============ 10 failed, 2957 passed, 36 skipped in 63.03s (0:01:03) ============
```
