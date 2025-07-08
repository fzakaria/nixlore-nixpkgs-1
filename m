From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.python-lsp-server: 1.12.2 -> 1.13.0
Date: Tue, 08 Jul 2025 20:42:33 +0000
Message-ID: <423602.c3050248617@nixpkgs.nixlore.dev>
In-Reply-To: <423602@nixpkgs.nixlore.dev>
References: <423602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423602#issuecomment-3050248617
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 423602`

Logs: https://github.com/GaetanLepage/nixpkgs-review-gha/actions/runs/16153824114

---
### `x86_64-linux`

  :x: 40 packages failed to build:

- python312Packages.pyls-flake8
- python312Packages.pyls-flake8.dist
- python312Packages.pyls-isort
- python312Packages.pyls-isort.dist
- python312Packages.pyls-memestra
- python312Packages.pyls-memestra.dist
- python312Packages.pyls-spyder
- python312Packages.pyls-spyder.dist
- python312Packages.pylsp-mypy
- python312Packages.pylsp-mypy.dist
- python312Packages.pylsp-rope
- python312Packages.pylsp-rope.dist
- python312Packages.python-lsp-black
- python312Packages.python-lsp-black.dist
- python312Packages.python-lsp-ruff
- python312Packages.python-lsp-ruff.dist
- python312Packages.python-lsp-server
- python312Packages.python-lsp-server.dist
- python312Packages.spyder
- python312Packages.spyder.dist
- python313Packages.pyls-flake8
- python313Packages.pyls-flake8.dist
- python313Packages.pyls-isort
- python313Packages.pyls-isort.dist
- python313Packages.pyls-memestra
- python313Packages.pyls-memestra.dist
- python313Packages.pyls-spyder
- python313Packages.pyls-spyder.dist
- python313Packages.pylsp-mypy
- python313Packages.pylsp-mypy.dist
- python313Packages.pylsp-rope
- python313Packages.pylsp-rope.dist
- python313Packages.python-lsp-black
- python313Packages.python-lsp-black.dist
- python313Packages.python-lsp-ruff
- python313Packages.python-lsp-ruff.dist
- python313Packages.python-lsp-server
- python313Packages.python-lsp-server.dist
- spyder (python313Packages.spyder)
- spyder.dist (python313Packages.spyder.dist)

---

Error logs: `x86_64-linux`

python312Packages.python-lsp-server
<pre>plugins: flaky-3.8.1, cov-nixpkgs-stub-1.0.0
collecting ...
collecting 144 items
collected 204 items / 1 error / 1 deselected / 203 selected

==================================== ERRORS ====================================
___________________ ERROR collecting test/test_python_lsp.py ___________________
ImportError while importing test module '/build/source/test/test_python_lsp.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/89laaz8x9pdydxzz74p0vd8vdj0szqbq-python3-3.12.11/lib/python3.12/importlib/__init__.py:90: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
test/test_python_lsp.py:11: in <module>
    import websockets
E   ModuleNotFoundError: No module named 'websockets'
----------------- generated xml file: /build/source/pytest.xml -----------------
=========================== short test summary info ============================
ERROR test/test_python_lsp.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
======================== 1 deselected, 1 error in 0.72s ========================</pre>

python313Packages.python-lsp-server
<pre>plugins: flaky-3.8.1, cov-nixpkgs-stub-1.0.0
collecting ...
collecting 99 items
collected 204 items / 1 error / 1 deselected / 203 selected

==================================== ERRORS ====================================
___________________ ERROR collecting test/test_python_lsp.py ___________________
ImportError while importing test module '/build/source/test/test_python_lsp.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/sd81bvmch7njdpwx3lkjslixcbj5mivz-python3-3.13.4/lib/python3.13/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
test/test_python_lsp.py:11: in <module>
    import websockets
E   ModuleNotFoundError: No module named 'websockets'
----------------- generated xml file: /build/source/pytest.xml -----------------
=========================== short test summary info ============================
ERROR test/test_python_lsp.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
======================== 1 deselected, 1 error in 1.21s ========================</pre>

---
### `aarch64-linux`

  :x: 40 packages failed to build:

- python312Packages.pyls-flake8
- python312Packages.pyls-flake8.dist
- python312Packages.pyls-isort
- python312Packages.pyls-isort.dist
- python312Packages.pyls-memestra
- python312Packages.pyls-memestra.dist
- python312Packages.pyls-spyder
- python312Packages.pyls-spyder.dist
- python312Packages.pylsp-mypy
- python312Packages.pylsp-mypy.dist
- python312Packages.pylsp-rope
- python312Packages.pylsp-rope.dist
- python312Packages.python-lsp-black
- python312Packages.python-lsp-black.dist
- python312Packages.python-lsp-ruff
- python312Packages.python-lsp-ruff.dist
- python312Packages.python-lsp-server
- python312Packages.python-lsp-server.dist
- python312Packages.spyder
- python312Packages.spyder.dist
- python313Packages.pyls-flake8
- python313Packages.pyls-flake8.dist
- python313Packages.pyls-isort
- python313Packages.pyls-isort.dist
- python313Packages.pyls-memestra
- python313Packages.pyls-memestra.dist
- python313Packages.pyls-spyder
- python313Packages.pyls-spyder.dist
- python313Packages.pylsp-mypy
- python313Packages.pylsp-mypy.dist
- python313Packages.pylsp-rope
- python313Packages.pylsp-rope.dist
- python313Packages.python-lsp-black
- python313Packages.python-lsp-black.dist
- python313Packages.python-lsp-ruff
- python313Packages.python-lsp-ruff.dist
- python313Packages.python-lsp-server
- python313Packages.python-lsp-server.dist
- spyder (python313Packages.spyder)
- spyder.dist (python313Packages.spyder.dist)

---

Error logs: `aarch64-linux`

python312Packages.python-lsp-server
<pre>testpaths: test
plugins: flaky-3.8.1, cov-nixpkgs-stub-1.0.0
collecting ...
collected 204 items / 1 error / 1 deselected / 203 selected

==================================== ERRORS ====================================
___________________ ERROR collecting test/test_python_lsp.py ___________________
ImportError while importing test module '/build/source/test/test_python_lsp.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/3ib0x9qs9bwg4nfkrk18rk1dx6yng0ga-python3-3.12.11/lib/python3.12/importlib/__init__.py:90: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
test/test_python_lsp.py:11: in <module>
    import websockets
E   ModuleNotFoundError: No module named 'websockets'
----------------- generated xml file: /build/source/pytest.xml -----------------
=========================== short test summary info ============================
ERROR test/test_python_lsp.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
======================== 1 deselected, 1 error in 0.56s ========================</pre>

python313Packages.python-lsp-server
<pre>testpaths: test
plugins: flaky-3.8.1, cov-nixpkgs-stub-1.0.0
collecting ...
collected 204 items / 1 error / 1 deselected / 203 selected

==================================== ERRORS ====================================
___________________ ERROR collecting test/test_python_lsp.py ___________________
ImportError while importing test module '/build/source/test/test_python_lsp.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/avgafrfq80hx92p98m60wh2khmnmxrzc-python3-3.13.4/lib/python3.13/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
test/test_python_lsp.py:11: in <module>
    import websockets
E   ModuleNotFoundError: No module named 'websockets'
----------------- generated xml file: /build/source/pytest.xml -----------------
=========================== short test summary info ============================
ERROR test/test_python_lsp.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
======================== 1 deselected, 1 error in 0.55s ========================</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 36 packages failed to build:

- python312Packages.pyls-flake8
- python312Packages.pyls-flake8.dist
- python312Packages.pyls-isort
- python312Packages.pyls-isort.dist
- python312Packages.pyls-memestra
- python312Packages.pyls-memestra.dist
- python312Packages.pyls-spyder
- python312Packages.pyls-spyder.dist
- python312Packages.pylsp-mypy
- python312Packages.pylsp-mypy.dist
- python312Packages.pylsp-rope
- python312Packages.pylsp-rope.dist
- python312Packages.python-lsp-black
- python312Packages.python-lsp-black.dist
- python312Packages.python-lsp-ruff
- python312Packages.python-lsp-ruff.dist
- python312Packages.python-lsp-server
- python312Packages.python-lsp-server.dist
- python313Packages.pyls-flake8
- python313Packages.pyls-flake8.dist
- python313Packages.pyls-isort
- python313Packages.pyls-isort.dist
- python313Packages.pyls-memestra
- python313Packages.pyls-memestra.dist
- python313Packages.pyls-spyder
- python313Packages.pyls-spyder.dist
- python313Packages.pylsp-mypy
- python313Packages.pylsp-mypy.dist
- python313Packages.pylsp-rope
- python313Packages.pylsp-rope.dist
- python313Packages.python-lsp-black
- python313Packages.python-lsp-black.dist
- python313Packages.python-lsp-ruff
- python313Packages.python-lsp-ruff.dist
- python313Packages.python-lsp-server
- python313Packages.python-lsp-server.dist

---

Error logs: `x86_64-darwin`

python312Packages.python-lsp-server
<pre>collecting 5 items
collecting 99 items
collecting 155 items / 1 error
collected 204 items / 1 error / 1 deselected / 203 selected

==================================== ERRORS ====================================
___________________ ERROR collecting test/test_python_lsp.py ___________________
ImportError while importing test module '/nix/build/nix-build-python3.12-python-lsp-server-1.13.0.drv-0/source/test/test_python_lsp.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/q2y1zwszjmsap7r6nbk4dxbcsm47abfx-python3-3.12.11/lib/python3.12/importlib/__init__.py:90: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
test/test_python_lsp.py:11: in <module>
    import websockets
E   ModuleNotFoundError: No module named 'websockets'
- generated xml file: /nix/build/nix-build-python3.12-python-lsp-server-1.13.0.drv-0/source/pytest.xml -
=========================== short test summary info ============================
ERROR test/test_python_lsp.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
======================== 1 deselected, 1 error in 2.32s ========================</pre>

python313Packages.python-lsp-server
<pre>collecting 5 items
collecting 99 items
collecting 159 items / 1 error
collected 204 items / 1 error / 1 deselected / 203 selected

==================================== ERRORS ====================================
___________________ ERROR collecting test/test_python_lsp.py ___________________
ImportError while importing test module '/nix/build/nix-build-python3.13-python-lsp-server-1.13.0.drv-0/source/test/test_python_lsp.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/il3s6rjh49l9ccg1nlqm93w67lcnfmqn-python3-3.13.4/lib/python3.13/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
test/test_python_lsp.py:11: in <module>
    import websockets
E   ModuleNotFoundError: No module named 'websockets'
- generated xml file: /nix/build/nix-build-python3.13-python-lsp-server-1.13.0.drv-0/source/pytest.xml -
=========================== short test summary info ============================
ERROR test/test_python_lsp.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
======================== 1 deselected, 1 error in 2.16s ========================</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 36 packages failed to build:

- python312Packages.pyls-flake8
- python312Packages.pyls-flake8.dist
- python312Packages.pyls-isort
- python312Packages.pyls-isort.dist
- python312Packages.pyls-memestra
- python312Packages.pyls-memestra.dist
- python312Packages.pyls-spyder
- python312Packages.pyls-spyder.dist
- python312Packages.pylsp-mypy
- python312Packages.pylsp-mypy.dist
- python312Packages.pylsp-rope
- python312Packages.pylsp-rope.dist
- python312Packages.python-lsp-black
- python312Packages.python-lsp-black.dist
- python312Packages.python-lsp-ruff
- python312Packages.python-lsp-ruff.dist
- python312Packages.python-lsp-server
- python312Packages.python-lsp-server.dist
- python313Packages.pyls-flake8
- python313Packages.pyls-flake8.dist
- python313Packages.pyls-isort
- python313Packages.pyls-isort.dist
- python313Packages.pyls-memestra
- python313Packages.pyls-memestra.dist
- python313Packages.pyls-spyder
- python313Packages.pyls-spyder.dist
- python313Packages.pylsp-mypy
- python313Packages.pylsp-mypy.dist
- python313Packages.pylsp-rope
- python313Packages.pylsp-rope.dist
- python313Packages.python-lsp-black
- python313Packages.python-lsp-black.dist
- python313Packages.python-lsp-ruff
- python313Packages.python-lsp-ruff.dist
- python313Packages.python-lsp-server
- python313Packages.python-lsp-server.dist

---

Error logs: `aarch64-darwin`

python312Packages.python-lsp-server
<pre>plugins: flaky-3.8.1, cov-nixpkgs-stub-1.0.0
collecting ...
collecting 204 items / 1 error
collected 204 items / 1 error / 1 deselected / 203 selected

==================================== ERRORS ====================================
___________________ ERROR collecting test/test_python_lsp.py ___________________
ImportError while importing test module '/nix/build/nix-build-python3.12-python-lsp-server-1.13.0.drv-0/source/test/test_python_lsp.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/q54d9qqlb27g2nf9ja4zsa89gl7b3yvm-python3-3.12.11/lib/python3.12/importlib/__init__.py:90: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
test/test_python_lsp.py:11: in <module>
    import websockets
E   ModuleNotFoundError: No module named 'websockets'
- generated xml file: /nix/build/nix-build-python3.12-python-lsp-server-1.13.0.drv-0/source/pytest.xml -
=========================== short test summary info ============================
ERROR test/test_python_lsp.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
======================== 1 deselected, 1 error in 0.57s ========================</pre>

python313Packages.python-lsp-server
<pre>plugins: flaky-3.8.1, cov-nixpkgs-stub-1.0.0
collecting ...
collecting 204 items / 1 error
collected 204 items / 1 error / 1 deselected / 203 selected

==================================== ERRORS ====================================
___________________ ERROR collecting test/test_python_lsp.py ___________________
ImportError while importing test module '/nix/build/nix-build-python3.13-python-lsp-server-1.13.0.drv-0/source/test/test_python_lsp.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/j1spz18w5a10r9nj4wpkyh0cx730rs4z-python3-3.13.4/lib/python3.13/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
test/test_python_lsp.py:11: in <module>
    import websockets
E   ModuleNotFoundError: No module named 'websockets'
- generated xml file: /nix/build/nix-build-python3.13-python-lsp-server-1.13.0.drv-0/source/pytest.xml -
=========================== short test summary info ============================
ERROR test/test_python_lsp.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
======================== 1 deselected, 1 error in 0.59s ========================</pre>
