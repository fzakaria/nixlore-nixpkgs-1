From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.schedula: init at 1.5.62
Date: Tue, 01 Jul 2025 22:16:52 +0000
Message-ID: <421536.c3025685457@nixpkgs.nixlore.dev>
In-Reply-To: <421536@nixpkgs.nixlore.dev>
References: <421536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421536#issuecomment-3025685457
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 421536`

Logs: https://github.com/GaetanLepage/nixpkgs-review-gha/actions/runs/16011238446

---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 4 packages built:

- python312Packages.schedula
- python312Packages.schedula.dist
- python313Packages.schedula
- python313Packages.schedula.dist

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 4 packages built:

- python312Packages.schedula
- python312Packages.schedula.dist
- python313Packages.schedula
- python313Packages.schedula.dist

---
### `x86_64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python312Packages.schedula
- python312Packages.schedula.dist
- python313Packages.schedula
- python313Packages.schedula.dist

---

Error logs: `x86_64-darwin`

python312Packages.schedula
<pre>    rv = reductor(4)

tests/test_dispatcher.py: 98 warnings
tests/test_readme.py: 6 warnings
  /nix/store/laznlnxwn0rzw6w1sw1ahcfj63fy74v9-python3.12-multiprocess-0.70.18/lib/python3.12/site-packages/multiprocess/popen_fork.py:66: DeprecationWarning: This process (pid=8954) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

tests/utils/test_blue.py: 16 warnings
tests/utils/test_io.py: 4 warnings
  /nix/store/q2y1zwszjmsap7r6nbk4dxbcsm47abfx-python3-3.12.11/lib/python3.12/pickle.py:576: DeprecationWarning: Pickle, copy, and deepcopy support will be removed from itertools in Python 3.14.
    rv = reduce(self.proto)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_readme.py::TestDoctest::runTest - AssertionError: 6 != 0 : (6, 55)
FAILED tests/utils/test_base.py::TestDoctest::runTest - AssertionError: 4 != 0 : (4, 25)
FAILED tests/utils/test_drw.py::TestDispatcherDraw::test_view - KeyError: 'plot'
FAILED tests/utils/test_web.py::TestDispatcherWeb::test_web - PermissionError: [Errno 1] Operation not permitted
FAILED tests/utils/test_web.py::TestDispatcherWeb::test_web_debug - PermissionError: [Errno 1] Operation not permitted
===== 5 failed, 95 passed, 1 deselected, 234 warnings in 70.25s (0:01:10) ======</pre>

python313Packages.schedula
<pre>
tests/test_dispatcher.py: 98 warnings
tests/test_readme.py: 6 warnings
  /nix/store/cg7g1gyq7cnsq0skfxy7mn95naag62ra-python3.13-multiprocess-0.70.18/lib/python3.13/site-packages/multiprocess/popen_fork.py:67: DeprecationWarning: This process (pid=9077) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

tests/utils/test_blue.py: 16 warnings
tests/utils/test_io.py: 4 warnings
  /nix/store/il3s6rjh49l9ccg1nlqm93w67lcnfmqn-python3-3.13.4/lib/python3.13/pickle.py:576: DeprecationWarning: Pickle, copy, and deepcopy support will be removed from itertools in Python 3.14.
    rv = reduce(self.proto)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_dispatcher.py::TestAsyncParallel::test_multiple - AssertionError: 5.168652057647705 not less than 5.089165210723877
FAILED tests/test_readme.py::TestDoctest::runTest - AssertionError: 6 != 0 : (6, 58)
FAILED tests/utils/test_base.py::TestDoctest::runTest - AssertionError: 4 != 0 : (4, 25)
FAILED tests/utils/test_drw.py::TestDispatcherDraw::test_view - KeyError: 'plot'
FAILED tests/utils/test_web.py::TestDispatcherWeb::test_web - PermissionError: [Errno 1] Operation not permitted
FAILED tests/utils/test_web.py::TestDispatcherWeb::test_web_debug - PermissionError: [Errno 1] Operation not permitted
===== 6 failed, 94 passed, 1 deselected, 234 warnings in 69.92s (0:01:09) ======</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python312Packages.schedula
- python312Packages.schedula.dist
- python313Packages.schedula
- python313Packages.schedula.dist

---

Error logs: `aarch64-darwin`

python312Packages.schedula
<pre>    rv = reductor(4)

tests/test_dispatcher.py: 97 warnings
tests/test_readme.py: 6 warnings
  /nix/store/h3778i8hp7kj1si0skvpdwb911qygn5w-python3.12-multiprocess-0.70.18/lib/python3.12/site-packages/multiprocess/popen_fork.py:66: DeprecationWarning: This process (pid=5438) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

tests/utils/test_blue.py: 16 warnings
tests/utils/test_io.py: 4 warnings
  /nix/store/q54d9qqlb27g2nf9ja4zsa89gl7b3yvm-python3-3.12.11/lib/python3.12/pickle.py:576: DeprecationWarning: Pickle, copy, and deepcopy support will be removed from itertools in Python 3.14.
    rv = reduce(self.proto)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_readme.py::TestDoctest::runTest - AssertionError: 6 != 0 : (6, 55)
FAILED tests/utils/test_base.py::TestDoctest::runTest - AssertionError: 4 != 0 : (4, 25)
FAILED tests/utils/test_drw.py::TestDispatcherDraw::test_view - KeyError: 'plot'
FAILED tests/utils/test_web.py::TestDispatcherWeb::test_web - PermissionError: [Errno 1] Operation not permitted
FAILED tests/utils/test_web.py::TestDispatcherWeb::test_web_debug - PermissionError: [Errno 1] Operation not permitted
========== 5 failed, 95 passed, 1 deselected, 233 warnings in 39.46s ===========</pre>

python313Packages.schedula
<pre>    rv = reductor(4)

tests/test_dispatcher.py: 94 warnings
tests/test_readme.py: 6 warnings
  /nix/store/hrjf7irvbix29zhsllbqxw1d4lkwfld2-python3.13-multiprocess-0.70.18/lib/python3.13/site-packages/multiprocess/popen_fork.py:67: DeprecationWarning: This process (pid=5461) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

tests/utils/test_blue.py: 16 warnings
tests/utils/test_io.py: 4 warnings
  /nix/store/j1spz18w5a10r9nj4wpkyh0cx730rs4z-python3-3.13.4/lib/python3.13/pickle.py:576: DeprecationWarning: Pickle, copy, and deepcopy support will be removed from itertools in Python 3.14.
    rv = reduce(self.proto)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_readme.py::TestDoctest::runTest - AssertionError: 6 != 0 : (6, 58)
FAILED tests/utils/test_base.py::TestDoctest::runTest - AssertionError: 4 != 0 : (4, 25)
FAILED tests/utils/test_drw.py::TestDispatcherDraw::test_view - KeyError: 'plot'
FAILED tests/utils/test_web.py::TestDispatcherWeb::test_web - PermissionError: [Errno 1] Operation not permitted
FAILED tests/utils/test_web.py::TestDispatcherWeb::test_web_debug - PermissionError: [Errno 1] Operation not permitted
========== 5 failed, 95 passed, 1 deselected, 230 warnings in 39.94s ===========</pre>
