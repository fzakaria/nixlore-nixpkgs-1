From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netket: init at 3.21.0
Date: Sat, 04 Apr 2026 18:01:38 +0000
Message-ID: <296740.c4187503549@nixpkgs.nixlore.dev>
In-Reply-To: <296740@nixpkgs.nixlore.dev>
References: <296740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296740#issuecomment-4187503549
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 296740`
Commit: [`a583f7134645cb45875215e18ccc9277092101fd`](https://github.com/NixOS/nixpkgs/commit/a583f7134645cb45875215e18ccc9277092101fd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a583f7134645cb45875215e18ccc9277092101fd..pull/296740/head))
Merge: [`401d72174c5d44bbc04bcadb5797349d00120b89`](https://github.com/NixOS/nixpkgs/commit/401d72174c5d44bbc04bcadb5797349d00120b89)

Logs: https://github.com/UlyssesZh/nixpkgs-review-gha/actions/runs/23983559526

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.netket
- python313Packages.netket.dist
- python313Packages.plum-dispatch
- python313Packages.plum-dispatch.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.netket
- python313Packages.netket.dist
- python313Packages.plum-dispatch
- python313Packages.plum-dispatch.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- python313Packages.plum-dispatch
- python313Packages.plum-dispatch.dist

---

Error logs: `x86_64-darwin`

python313Packages.plum-dispatch
<pre>tests/test_method.py:175: AssertionError
=============================== warnings summary ===============================
tests/test_type.py::test_is_faithful
  /nix/store/wzpqlnzqknbkrllyibppaf7sm83r7kvf-python3.13-plum-dispatch-2.8.0/lib/python3.13/site-packages/plum/_type.py:298: UserWarning: Could not resolve the type hint of `1`. I have ended the resolution here to not make your code break, but some types might not be working correctly. Please open an issue at https://github.com/beartype/plum.
    return _is_faithful(resolve_type_hint(x))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
SKIPPED [2] ../../../store/zgssf2rq8g0dbqj1lfyfs87l6ipfjyl4-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/unittest.py:498: `multipledispatch` is not installed.
SKIPPED [8] ../../../store/zgssf2rq8g0dbqj1lfyfs87l6ipfjyl4-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/unittest.py:498: `multipledispatch` and `multimethod` not installed.
SKIPPED [3] ../../../store/zgssf2rq8g0dbqj1lfyfs87l6ipfjyl4-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/unittest.py:498: `package` is not a real package.
SKIPPED [15] ../../../store/zgssf2rq8g0dbqj1lfyfs87l6ipfjyl4-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/unittest.py:498: Example code
SKIPPED [1] ../../../store/zgssf2rq8g0dbqj1lfyfs87l6ipfjyl4-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/unittest.py:498: Definition
SKIPPED [11] ../../../store/zgssf2rq8g0dbqj1lfyfs87l6ipfjyl4-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/unittest.py:498: Requires `tensorflow`.
SKIPPED [1] ../../../store/zgssf2rq8g0dbqj1lfyfs87l6ipfjyl4-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/unittest.py:498: Example
SKIPPED [2] ../../../store/zgssf2rq8g0dbqj1lfyfs87l6ipfjyl4-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/unittest.py:498: Result depends on NumPy version.
XFAIL tests/test_init.py::test_beartype_on_strategy
XFAIL tests/test_signature.py::test_117_case2 - bug #117
FAILED tests/test_method.py::test_methodlist_repr - AssertionError: assert &#x27;List of 2 me...] f(x: float)&#x27; == &#x27;List of 2 me...x1...
======= 1 failed, 393 passed, 43 skipped, 2 xfailed, 1 warning in 12.41s =======</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- python313Packages.plum-dispatch
- python313Packages.plum-dispatch.dist

---

Error logs: `aarch64-darwin`

python313Packages.plum-dispatch
<pre>tests/test_method.py:175: AssertionError
=============================== warnings summary ===============================
tests/test_type.py::test_is_faithful
  /nix/store/762k5c459rimhf5arnp6zg3gb1wm9vcz-python3.13-plum-dispatch-2.8.0/lib/python3.13/site-packages/plum/_type.py:298: UserWarning: Could not resolve the type hint of `1`. I have ended the resolution here to not make your code break, but some types might not be working correctly. Please open an issue at https://github.com/beartype/plum.
    return _is_faithful(resolve_type_hint(x))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
SKIPPED [2] ../../../store/0xm2ndxjgabk4h0j78xix5grswigdk0q-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/unittest.py:498: `multipledispatch` is not installed.
SKIPPED [8] ../../../store/0xm2ndxjgabk4h0j78xix5grswigdk0q-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/unittest.py:498: `multipledispatch` and `multimethod` not installed.
SKIPPED [3] ../../../store/0xm2ndxjgabk4h0j78xix5grswigdk0q-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/unittest.py:498: `package` is not a real package.
SKIPPED [15] ../../../store/0xm2ndxjgabk4h0j78xix5grswigdk0q-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/unittest.py:498: Example code
SKIPPED [1] ../../../store/0xm2ndxjgabk4h0j78xix5grswigdk0q-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/unittest.py:498: Definition
SKIPPED [11] ../../../store/0xm2ndxjgabk4h0j78xix5grswigdk0q-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/unittest.py:498: Requires `tensorflow`.
SKIPPED [1] ../../../store/0xm2ndxjgabk4h0j78xix5grswigdk0q-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/unittest.py:498: Example
SKIPPED [2] ../../../store/0xm2ndxjgabk4h0j78xix5grswigdk0q-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/unittest.py:498: Result depends on NumPy version.
XFAIL tests/test_init.py::test_beartype_on_strategy
XFAIL tests/test_signature.py::test_117_case2 - bug #117
FAILED tests/test_method.py::test_methodlist_repr - AssertionError: assert &#x27;List of 2 me...] f(x: float)&#x27; == &#x27;List of 2 me...x1...
======= 1 failed, 393 passed, 43 skipped, 2 xfailed, 1 warning in 5.40s ========</pre>
