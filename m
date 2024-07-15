From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.optree: 0.11.0 -> 0.12.1
Date: Mon, 15 Jul 2024 16:48:48 +0000
Message-ID: <327295.r2178221497@nixpkgs.nixlore.dev>
In-Reply-To: <327295@nixpkgs.nixlore.dev>
References: <327295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327295#pullrequestreview-2178221497
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`python311Packages.objax` is broken on `master`:

```bash
=========================== short test summary info ============================
FAILED tests/normalization.py::TestSyncBatchnorm::test_syncbn_0d - AssertionError: 0.0 not greater than 1e-05
FAILED tests/normalization.py::TestSyncBatchnorm::test_syncbn_1d - AssertionError: 0.0 not greater than 1e-05
FAILED tests/normalization.py::TestSyncBatchnorm::test_syncbn_2d - AssertionError: 0.0 not greater than 1e-05
FAILED tests/parallel.py::TestParallel::test_jit_parallel_reducers - TypeError: sub got incompatible shapes for broadcasting: (8, 12, 4), (1, 96...
FAILED tests/parallel.py::TestParallel::test_parallel_reducers - TypeError: sub got incompatible shapes for broadcasting: (8, 12, 4), (1, 96...
FAILED tests/parallel.py::TestParallel::test_trainvar_assign_multivalue - TypeError: add got incompatible shapes for broadcasting: (2,), (8,).
==== 6 failed, 217 passed, 7 deselected, 172 warnings in 162.82s (0:02:42) =====
/nix/store/5r0df66ikad3xw06azlqvswcvncll8wa-stdenv-linux/setup: line 1641: pop_var_context: head of shell_variables not a function context
```

Reviewed-by: Pandapip1 <Pandapip1@users.noreply.github.com>
