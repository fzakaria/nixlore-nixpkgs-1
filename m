From: "funkeleinhorn" <funkeleinhorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruff: 0.2.2 -> 0.3.0
Date: Fri, 01 Mar 2024 16:02:50 +0000
Message-ID: <292359.c1973450328@nixpkgs.nixlore.dev>
In-Reply-To: <292359@nixpkgs.nixlore.dev>
References: <292359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292359#issuecomment-1973450328
X-GitHub-Login: funkeleinhorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fabaff python312Packages.pytest-examples also fails to build on current master on x86_darwin:

```
pytest_examples/traceback.py:81: DeprecationWarning
=========================== short test summary info ============================
FAILED tests/test_run_examples.py::test_run_example_ok_fail - AssertionError: assert ['test_run_ex...arnings.html'] == ['', '>   ass...se...
FAILED tests/test_run_examples.py::test_run_directly - DeprecationWarning: co_lnotab is deprecated, use co_lines instead.
============ 2 failed, 69 passed, 1 deselected, 1 xfailed in 2.76s =============
```

building python312Packages.pytest-examples on [1c37aef](https://github.com/NixOS/nixpkgs/commit/1c37aef70fa4c05c94e7ba916d3e09a8959a03c8) fails with the same test failures.
