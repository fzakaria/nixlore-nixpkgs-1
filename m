From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ale-py: 0.11.1 -> 0.11.2
Date: Sun, 13 Jul 2025 13:01:49 +0000
Message-ID: <424817.c3067035713@nixpkgs.nixlore.dev>
In-Reply-To: <424817@nixpkgs.nixlore.dev>
References: <424817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424817#issuecomment-3067035713
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 424817`

Logs: https://github.com/GaetanLepage/nixpkgs-review-gha/actions/runs/16249006712

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python312Packages.torchrl
- python312Packages.torchrl.dist

  :white_check_mark: 6 packages built:

- python312Packages.ale-py
- python312Packages.ale-py.dist
- python312Packages.shimmy
- python312Packages.shimmy.dist
- python312Packages.stable-baselines3
- python312Packages.stable-baselines3.dist

---

Error logs: `x86_64-linux`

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
FAILED test/test_collector.py::TestCollectorGeneric::test_env_that_errors[MultiSyncDataCollector] - ValueError: process object is closed
= 1 failed, 20336 passed, 4583 skipped, 1251 deselected, 87412 warnings in 2321.24s (0:38:41) =</pre>

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- python312Packages.ale-py
- python312Packages.ale-py.dist
- python312Packages.shimmy
- python312Packages.shimmy.dist
- python312Packages.stable-baselines3
- python312Packages.stable-baselines3.dist
- python312Packages.torchrl
- python312Packages.torchrl.dist
