From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytest-asyncio: 0.26.0 -> 1.0.0
Date: Sat, 05 Jul 2025 09:02:03 +0000
Message-ID: <411031.c3038560348@nixpkgs.nixlore.dev>
In-Reply-To: <411031@nixpkgs.nixlore.dev>
References: <411031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411031#issuecomment-3038560348
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 411031 --package python312Packages.pytest-asyncio.tests --package python313Packages.pytest-asyncio.tests`
Commit: `2bd027d386031b37fa541333152ce6bb58b6b92e`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python312Packages.pytest-asyncio.tests.pytest
- python313Packages.pytest-asyncio.tests.pytest

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python312Packages.pytest-asyncio.tests.pytest
- python313Packages.pytest-asyncio.tests.pytest

---
### `x86_64-darwin`

  :x: 2 packages failed to build:

- python312Packages.pytest-asyncio.tests.pytest
- python313Packages.pytest-asyncio.tests.pytest

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- python312Packages.pytest-asyncio.tests.pytest
- python313Packages.pytest-asyncio.tests.pytest

---

Error logs: `x86_64-linux`

python312Packages.pytest-asyncio.tests.pytest
<pre>
  Full diff:
    {
        'errors': 0,
  -     'failed': 1,
  ?               ^
  +     'failed': 0,
  ?               ^
        'passed': 0,
  -     'skipped': 0,
  ?                ^
  +     'skipped': 1,
  ?                ^
        'xfailed': 0,
        'xpassed': 0,
    }
FAILED tests/test_simple.py::TestEventLoopStartedBeforeFixtures::test_no_event_loop - AttributeError: 'coroutine' object has no attribute 'run_in_executor'
FAILED tests/test_simple.py::TestEventLoopStartedBeforeFixtures::test_event_loop_after_fixture - AttributeError: 'coroutine' object has no attribute 'run_in_executor'
FAILED tests/test_simple.py::TestEventLoopStartedBeforeFixtures::test_event_loop_before_fixture - AttributeError: 'coroutine' object has no attribute 'run_in_executor'
================== 7 failed, 137 passed, 7 warnings in 49.88s ==================</pre>

python313Packages.pytest-asyncio.tests.pytest
<pre>
  Full diff:
    {
        'errors': 0,
  -     'failed': 1,
  ?               ^
  +     'failed': 0,
  ?               ^
        'passed': 0,
  -     'skipped': 0,
  ?                ^
  +     'skipped': 1,
  ?                ^
        'xfailed': 0,
        'xpassed': 0,
    }
FAILED tests/test_simple.py::TestEventLoopStartedBeforeFixtures::test_no_event_loop - AttributeError: 'coroutine' object has no attribute 'run_in_executor'
FAILED tests/test_simple.py::TestEventLoopStartedBeforeFixtures::test_event_loop_after_fixture - AttributeError: 'coroutine' object has no attribute 'run_in_executor'
FAILED tests/test_simple.py::TestEventLoopStartedBeforeFixtures::test_event_loop_before_fixture - AttributeError: 'coroutine' object has no attribute 'run_in_executor'
================== 7 failed, 137 passed, 7 warnings in 48.66s ==================</pre>

---

Error logs: `aarch64-darwin`

python312Packages.pytest-asyncio.tests.pytest
<pre>
  Full diff:
    {
        'errors': 0,
  -     'failed': 1,
  ?               ^
  +     'failed': 0,
  ?               ^
        'passed': 0,
  -     'skipped': 0,
  ?                ^
  +     'skipped': 1,
  ?                ^
        'xfailed': 0,
        'xpassed': 0,
    }
FAILED tests/test_simple.py::TestEventLoopStartedBeforeFixtures::test_no_event_loop - AttributeError: 'coroutine' object has no attribute 'run_in_executor'
FAILED tests/test_simple.py::TestEventLoopStartedBeforeFixtures::test_event_loop_after_fixture - AttributeError: 'coroutine' object has no attribute 'run_in_executor'
FAILED tests/test_simple.py::TestEventLoopStartedBeforeFixtures::test_event_loop_before_fixture - AttributeError: 'coroutine' object has no attribute 'run_in_executor'
================== 7 failed, 137 passed, 7 warnings in 40.92s ==================</pre>

---

It seems like the passthru tests are failing here.
