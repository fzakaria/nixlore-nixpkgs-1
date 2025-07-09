From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pebble: re-enable darwin tests
Date: Wed, 09 Jul 2025 16:25:33 +0000
Message-ID: <423574.c3053280958@nixpkgs.nixlore.dev>
In-Reply-To: <423574@nixpkgs.nixlore.dev>
References: <423574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423574#issuecomment-3053280958
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests seem to fail for me (on GitHub Actions) unless the sandbox is completely disabled...

---

## `nixpkgs-review` result for [#423574](https://github.com/NixOS/nixpkgs/pull/423574)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 423574 `

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/16174182195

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

----

## `nixpkgs-review` result for [#423574](https://github.com/NixOS/nixpkgs/pull/423574)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 423574 `

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/16173862607

---
### `x86_64-darwin` (sandbox = relaxed)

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
===== 95 failed, 312 passed, 3 skipped, 135 warnings in 206.43s (0:03:26) ======</pre>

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
===== 95 failed, 312 passed, 3 skipped, 135 warnings in 203.35s (0:03:23) ======</pre>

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
===== 95 failed, 312 passed, 3 skipped, 130 warnings in 127.92s (0:02:07) ======</pre>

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
===== 95 failed, 312 passed, 3 skipped, 130 warnings in 127.39s (0:02:07) ======</pre>

----

## `nixpkgs-review` result for [#423574](https://github.com/NixOS/nixpkgs/pull/423574)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 423574 `

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/16173470378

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
===== 95 failed, 312 passed, 3 skipped, 134 warnings in 201.63s (0:03:21) ======</pre>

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
===== 95 failed, 312 passed, 3 skipped, 134 warnings in 201.18s (0:03:21) ======</pre>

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
===== 95 failed, 312 passed, 3 skipped, 136 warnings in 134.15s (0:02:14) ======</pre>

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
===== 95 failed, 312 passed, 3 skipped, 134 warnings in 137.50s (0:02:17) ======</pre>
