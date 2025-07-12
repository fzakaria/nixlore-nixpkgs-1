From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.tensordict: 0.8.3 -> 0.9.0
Date: Sat, 12 Jul 2025 12:21:25 +0000
Message-ID: <423963.c3065184687@nixpkgs.nixlore.dev>
In-Reply-To: <423963@nixpkgs.nixlore.dev>
References: <423963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423963#issuecomment-3065184687
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 423963`
Commit: `eacce71119f98e5776ac61c4533792af22cc0d8a`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python312Packages.torchrl
- python312Packages.torchrl.dist

  :white_check_mark: 4 packages built:

- python312Packages.tensordict
- python312Packages.tensordict.dist
- python313Packages.tensordict
- python313Packages.tensordict.dist

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python312Packages.torchrl
- python312Packages.torchrl.dist

  :white_check_mark: 4 packages built:

- python312Packages.tensordict
- python312Packages.tensordict.dist
- python313Packages.tensordict
- python313Packages.tensordict.dist

---
### `x86_64-darwin`

  :white_check_mark: 4 packages built:

- python312Packages.tensordict
- python312Packages.tensordict.dist
- python313Packages.tensordict
- python313Packages.tensordict.dist

---
### `aarch64-darwin`

  :white_check_mark: 4 packages built:

- python312Packages.tensordict
- python312Packages.tensordict.dist
- python313Packages.tensordict
- python313Packages.tensordict.dist

---

Error logs: `x86_64-linux`

python312Packages.torchrl
<pre>SKIPPED [1] test/test_transforms.py:1633: Testing R3M on cuda only
SKIPPED [8] test/test_transforms.py:1669: Testing R3M on cuda only
SKIPPED [2] test/test_transforms.py:1718: Testing R3M on cuda only
SKIPPED [1] test/test_transforms.py:1770: no dm_control detected
SKIPPED [2] test/test_transforms.py:8931: Testing VIP on cuda only
SKIPPED [4] test/test_transforms.py:8967: Testing VIP on cuda only
SKIPPED [1] test/test_transforms.py:9064: Testing VIP on cuda only
SKIPPED [8] test/test_transforms.py:9154: Testing VIP on cuda only
SKIPPED [2] test/test_transforms.py:9201: Testing VIP on cuda only
SKIPPED [2] test/test_transforms.py:9385: VC1 should run on cuda
SKIPPED [2] test/test_transforms.py:9464: VC1 should run on cuda
SKIPPED [1] test/test_transforms.py:9785: Nested spawned multiprocessed is currently failing in python 3.11. See https://github.com/python/cpython/pull/108568 for info and fix.
SKIPPED [1] test/test_transforms.py:10169: Nested spawned multiprocessed is currently failing in python 3.11. See https://github.com/python/cpython/pull/108568 for info and fix.
SKIPPED [1] test/test_transforms.py:10762: no cuda device found
SKIPPED [1] test/test_transforms.py:11438: no dm_control detected
ERROR test/test_rlhf.py::test_create_or_load_dataset[comp-TensorDictTokenizer-pre_tokenization_hook-12]
ERROR test/test_rlhf.py::test_create_or_load_dataset[comp-TensorDictTokenizer-pre_tokenization_hook-550]
ERROR test/test_rlhf.py::test_create_or_load_dataset[tldr-PromptTensorDictTokenizer-None-12]
ERROR test/test_rlhf.py::test_create_or_load_dataset[tldr-PromptTensorDictTokenizer-None-550]
= 20880 passed, 3004 skipped, 2443 deselected, 82744 warnings, 4 errors in 1487.49s (0:24:47) =</pre>

---

Error logs: `aarch64-linux`

python312Packages.torchrl
<pre>SKIPPED [1] test/test_transforms.py:1633: Testing R3M on cuda only
SKIPPED [8] test/test_transforms.py:1669: Testing R3M on cuda only
SKIPPED [2] test/test_transforms.py:1718: Testing R3M on cuda only
SKIPPED [1] test/test_transforms.py:1770: no dm_control detected
SKIPPED [2] test/test_transforms.py:8931: Testing VIP on cuda only
SKIPPED [4] test/test_transforms.py:8967: Testing VIP on cuda only
SKIPPED [1] test/test_transforms.py:9064: Testing VIP on cuda only
SKIPPED [8] test/test_transforms.py:9154: Testing VIP on cuda only
SKIPPED [2] test/test_transforms.py:9201: Testing VIP on cuda only
SKIPPED [2] test/test_transforms.py:9385: VC1 should run on cuda
SKIPPED [2] test/test_transforms.py:9464: VC1 should run on cuda
SKIPPED [1] test/test_transforms.py:9785: Nested spawned multiprocessed is currently failing in python 3.11. See https://github.com/python/cpython/pull/108568 for info and fix.
SKIPPED [1] test/test_transforms.py:10169: Nested spawned multiprocessed is currently failing in python 3.11. See https://github.com/python/cpython/pull/108568 for info and fix.
SKIPPED [1] test/test_transforms.py:10762: no cuda device found
SKIPPED [1] test/test_transforms.py:11438: no dm_control detected
ERROR test/test_rlhf.py::test_create_or_load_dataset[comp-TensorDictTokenizer-pre_tokenization_hook-12]
ERROR test/test_rlhf.py::test_create_or_load_dataset[comp-TensorDictTokenizer-pre_tokenization_hook-550]
ERROR test/test_rlhf.py::test_create_or_load_dataset[tldr-PromptTensorDictTokenizer-None-12]
ERROR test/test_rlhf.py::test_create_or_load_dataset[tldr-PromptTensorDictTokenizer-None-550]
= 20876 passed, 3004 skipped, 2447 deselected, 82740 warnings, 4 errors in 3010.84s (0:50:10) =</pre>
