From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pebble: re-enable darwin tests
Date: Wed, 16 Jul 2025 21:36:48 +0000
Message-ID: <423574.c3081064753@nixpkgs.nixlore.dev>
In-Reply-To: <423574@nixpkgs.nixlore.dev>
References: <423574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423574#issuecomment-3081064753
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still fails without sandbox.

## `nixpkgs-review` result for [#423574](https://github.com/NixOS/nixpkgs/pull/423574)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 423574 `

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/16330574286

---
### `x86_64-linux`

  :white_check_mark: 9 packages built:

- aocd (python313Packages.aocd)
- aocd.dist (python313Packages.aocd.dist)
- cvise
- python312Packages.aocd
- python312Packages.aocd.dist
- python312Packages.pebble
- python312Packages.pebble.dist
- python313Packages.pebble
- python313Packages.pebble.dist

---
### `aarch64-linux`

  :white_check_mark: 9 packages built:

- aocd (python313Packages.aocd)
- aocd.dist (python313Packages.aocd.dist)
- cvise
- python312Packages.aocd
- python312Packages.aocd.dist
- python312Packages.pebble
- python312Packages.pebble.dist
- python313Packages.pebble
- python313Packages.pebble.dist

---
### `x86_64-darwin` (sandbox = true)

  :x: 8 packages failed to build:

- aocd (python313Packages.aocd)
- aocd.dist (python313Packages.aocd.dist)
- python312Packages.aocd
- python312Packages.aocd.dist
- python312Packages.pebble
- python312Packages.pebble.dist
- python313Packages.pebble
- python313Packages.pebble.dist

---

Error logs: `x86_64-darwin`

python312Packages.pebble
<pre>FAILED test/test_process_pool_forkserver.py::TestProcessPool::test_process_pool_stop_large_data - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestProcessPool::test_process_pool_stop_stopped - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestProcessPool::test_process_pool_stop_stopped_callback - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestProcessPool::test_process_pool_stop_timeout - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestProcessPool::test_process_pool_stopped - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestProcessPool::test_process_pool_timeout - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestProcessPool::test_process_pool_timeout_callback - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestAsyncIOProcessPool::test_process_pool_callback - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestAsyncIOProcessPool::test_process_pool_cancel - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestAsyncIOProcessPool::test_process_pool_cancel_callback - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestAsyncIOProcessPool::test_process_pool_error_callback - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestAsyncIOProcessPool::test_process_pool_error_returned - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestAsyncIOProcessPool::test_process_pool_multiple_futures - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestAsyncIOProcessPool::test_process_pool_single_future - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestAsyncIOProcessPool::test_process_pool_stop_cancel - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestAsyncIOProcessPool::test_process_pool_stop_timeout - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestAsyncIOProcessPool::test_process_pool_timeout - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestAsyncIOProcessPool::test_process_pool_timeout_callback - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestProcessPoolDeadlockOnResult::test_pool_deadlock - concurrent.futures.process.BrokenProcessPool
= 94 failed, 310 passed, 3 skipped, 3 deselected, 129 warnings in 156.26s (0:02:36) =</pre>

python313Packages.pebble
<pre>FAILED test/test_process_pool_forkserver.py::TestProcessPool::test_process_pool_stop_large_data - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestProcessPool::test_process_pool_stop_stopped - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestProcessPool::test_process_pool_stop_stopped_callback - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestProcessPool::test_process_pool_stop_timeout - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestProcessPool::test_process_pool_stopped - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestProcessPool::test_process_pool_timeout - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestProcessPool::test_process_pool_timeout_callback - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestAsyncIOProcessPool::test_process_pool_callback - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestAsyncIOProcessPool::test_process_pool_cancel - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestAsyncIOProcessPool::test_process_pool_cancel_callback - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestAsyncIOProcessPool::test_process_pool_error_callback - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestAsyncIOProcessPool::test_process_pool_error_returned - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestAsyncIOProcessPool::test_process_pool_multiple_futures - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestAsyncIOProcessPool::test_process_pool_single_future - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestAsyncIOProcessPool::test_process_pool_stop_cancel - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestAsyncIOProcessPool::test_process_pool_stop_timeout - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestAsyncIOProcessPool::test_process_pool_timeout - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestAsyncIOProcessPool::test_process_pool_timeout_callback - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestProcessPoolDeadlockOnResult::test_pool_deadlock - concurrent.futures.process.BrokenProcessPool
= 94 failed, 310 passed, 3 skipped, 3 deselected, 127 warnings in 154.56s (0:02:34) =</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 8 packages failed to build:

- aocd (python313Packages.aocd)
- aocd.dist (python313Packages.aocd.dist)
- python312Packages.aocd
- python312Packages.aocd.dist
- python312Packages.pebble
- python312Packages.pebble.dist
- python313Packages.pebble
- python313Packages.pebble.dist

---

Error logs: `aarch64-darwin`

python312Packages.pebble
<pre>FAILED test/test_process_pool_forkserver.py::TestProcessPool::test_process_pool_stop_large_data - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestProcessPool::test_process_pool_stop_stopped - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestProcessPool::test_process_pool_stop_stopped_callback - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestProcessPool::test_process_pool_stop_timeout - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestProcessPool::test_process_pool_stopped - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestProcessPool::test_process_pool_timeout - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestProcessPool::test_process_pool_timeout_callback - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestAsyncIOProcessPool::test_process_pool_callback - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestAsyncIOProcessPool::test_process_pool_cancel - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestAsyncIOProcessPool::test_process_pool_cancel_callback - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestAsyncIOProcessPool::test_process_pool_error_callback - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestAsyncIOProcessPool::test_process_pool_error_returned - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestAsyncIOProcessPool::test_process_pool_multiple_futures - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestAsyncIOProcessPool::test_process_pool_single_future - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestAsyncIOProcessPool::test_process_pool_stop_cancel - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestAsyncIOProcessPool::test_process_pool_stop_timeout - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestAsyncIOProcessPool::test_process_pool_timeout - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestAsyncIOProcessPool::test_process_pool_timeout_callback - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestProcessPoolDeadlockOnResult::test_pool_deadlock - concurrent.futures.process.BrokenProcessPool
= 94 failed, 310 passed, 3 skipped, 3 deselected, 128 warnings in 105.07s (0:01:45) =</pre>

python313Packages.pebble
<pre>FAILED test/test_process_pool_forkserver.py::TestProcessPool::test_process_pool_stop_large_data - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestProcessPool::test_process_pool_stop_stopped - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestProcessPool::test_process_pool_stop_stopped_callback - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestProcessPool::test_process_pool_stop_timeout - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestProcessPool::test_process_pool_stopped - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestProcessPool::test_process_pool_timeout - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestProcessPool::test_process_pool_timeout_callback - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestAsyncIOProcessPool::test_process_pool_callback - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestAsyncIOProcessPool::test_process_pool_cancel - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestAsyncIOProcessPool::test_process_pool_cancel_callback - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestAsyncIOProcessPool::test_process_pool_error_callback - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestAsyncIOProcessPool::test_process_pool_error_returned - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestAsyncIOProcessPool::test_process_pool_multiple_futures - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestAsyncIOProcessPool::test_process_pool_single_future - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestAsyncIOProcessPool::test_process_pool_stop_cancel - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestAsyncIOProcessPool::test_process_pool_stop_timeout - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestAsyncIOProcessPool::test_process_pool_timeout - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestAsyncIOProcessPool::test_process_pool_timeout_callback - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestProcessPoolDeadlockOnResult::test_pool_deadlock - concurrent.futures.process.BrokenProcessPool
= 94 failed, 310 passed, 3 skipped, 3 deselected, 127 warnings in 104.92s (0:01:44) =</pre>

## `nixpkgs-review` result for [#423574](https://github.com/NixOS/nixpkgs/pull/423574)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 423574 `

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/16330594385

---
### `x86_64-linux`

  :white_check_mark: 9 packages built:

- aocd (python313Packages.aocd)
- aocd.dist (python313Packages.aocd.dist)
- cvise
- python312Packages.aocd
- python312Packages.aocd.dist
- python312Packages.pebble
- python312Packages.pebble.dist
- python313Packages.pebble
- python313Packages.pebble.dist

---
### `aarch64-linux`

  :white_check_mark: 9 packages built:

- aocd (python313Packages.aocd)
- aocd.dist (python313Packages.aocd.dist)
- cvise
- python312Packages.aocd
- python312Packages.aocd.dist
- python312Packages.pebble
- python312Packages.pebble.dist
- python313Packages.pebble
- python313Packages.pebble.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 8 packages built:

- aocd (python313Packages.aocd)
- aocd.dist (python313Packages.aocd.dist)
- python312Packages.aocd
- python312Packages.aocd.dist
- python312Packages.pebble
- python312Packages.pebble.dist
- python313Packages.pebble
- python313Packages.pebble.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 8 packages failed to build:

- aocd (python313Packages.aocd)
- aocd.dist (python313Packages.aocd.dist)
- python312Packages.aocd
- python312Packages.aocd.dist
- python312Packages.pebble
- python312Packages.pebble.dist
- python313Packages.pebble
- python313Packages.pebble.dist

---

Error logs: `aarch64-darwin`

python312Packages.pebble
<pre>FAILED test/test_process_pool_forkserver.py::TestProcessPool::test_process_pool_stop_large_data - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestProcessPool::test_process_pool_stop_stopped - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestProcessPool::test_process_pool_stop_stopped_callback - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestProcessPool::test_process_pool_stop_timeout - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestProcessPool::test_process_pool_stopped - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestProcessPool::test_process_pool_timeout - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestProcessPool::test_process_pool_timeout_callback - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestAsyncIOProcessPool::test_process_pool_callback - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestAsyncIOProcessPool::test_process_pool_cancel - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestAsyncIOProcessPool::test_process_pool_cancel_callback - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestAsyncIOProcessPool::test_process_pool_error_callback - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestAsyncIOProcessPool::test_process_pool_error_returned - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestAsyncIOProcessPool::test_process_pool_multiple_futures - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestAsyncIOProcessPool::test_process_pool_single_future - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestAsyncIOProcessPool::test_process_pool_stop_cancel - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestAsyncIOProcessPool::test_process_pool_stop_timeout - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestAsyncIOProcessPool::test_process_pool_timeout - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestAsyncIOProcessPool::test_process_pool_timeout_callback - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestProcessPoolDeadlockOnResult::test_pool_deadlock - concurrent.futures.process.BrokenProcessPool
= 94 failed, 310 passed, 3 skipped, 3 deselected, 129 warnings in 121.45s (0:02:01) =</pre>

python313Packages.pebble
<pre>FAILED test/test_process_pool_forkserver.py::TestProcessPool::test_process_pool_stop_large_data - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestProcessPool::test_process_pool_stop_stopped - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestProcessPool::test_process_pool_stop_stopped_callback - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestProcessPool::test_process_pool_stop_timeout - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestProcessPool::test_process_pool_stopped - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestProcessPool::test_process_pool_timeout - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestProcessPool::test_process_pool_timeout_callback - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestAsyncIOProcessPool::test_process_pool_callback - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestAsyncIOProcessPool::test_process_pool_cancel - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestAsyncIOProcessPool::test_process_pool_cancel_callback - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestAsyncIOProcessPool::test_process_pool_error_callback - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestAsyncIOProcessPool::test_process_pool_error_returned - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestAsyncIOProcessPool::test_process_pool_multiple_futures - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestAsyncIOProcessPool::test_process_pool_single_future - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestAsyncIOProcessPool::test_process_pool_stop_cancel - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestAsyncIOProcessPool::test_process_pool_stop_timeout - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestAsyncIOProcessPool::test_process_pool_timeout - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestAsyncIOProcessPool::test_process_pool_timeout_callback - concurrent.futures.process.BrokenProcessPool
FAILED test/test_process_pool_forkserver.py::TestProcessPoolDeadlockOnResult::test_pool_deadlock - concurrent.futures.process.BrokenProcessPool
= 94 failed, 310 passed, 3 skipped, 3 deselected, 128 warnings in 125.44s (0:02:05) =</pre>

## `nixpkgs-review` result for [#423574](https://github.com/NixOS/nixpkgs/pull/423574)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 423574 `

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/16330590956

---
### `x86_64-linux`

  :white_check_mark: 9 packages built:

- aocd (python313Packages.aocd)
- aocd.dist (python313Packages.aocd.dist)
- cvise
- python312Packages.aocd
- python312Packages.aocd.dist
- python312Packages.pebble
- python312Packages.pebble.dist
- python313Packages.pebble
- python313Packages.pebble.dist

---
### `aarch64-linux`

  :white_check_mark: 9 packages built:

- aocd (python313Packages.aocd)
- aocd.dist (python313Packages.aocd.dist)
- cvise
- python312Packages.aocd
- python312Packages.aocd.dist
- python312Packages.pebble
- python312Packages.pebble.dist
- python313Packages.pebble
- python313Packages.pebble.dist

---
### `x86_64-darwin` (sandbox = false)

  :white_check_mark: 8 packages built:

- aocd (python313Packages.aocd)
- aocd.dist (python313Packages.aocd.dist)
- python312Packages.aocd
- python312Packages.aocd.dist
- python312Packages.pebble
- python312Packages.pebble.dist
- python313Packages.pebble
- python313Packages.pebble.dist

---
### `aarch64-darwin` (sandbox = false)

  :white_check_mark: 8 packages built:

- aocd (python313Packages.aocd)
- aocd.dist (python313Packages.aocd.dist)
- python312Packages.aocd
- python312Packages.aocd.dist
- python312Packages.pebble
- python312Packages.pebble.dist
- python313Packages.pebble
- python313Packages.pebble.dist
