From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jupytext: 1.17.1 -> 1.17.2
Date: Sat, 07 Jun 2025 23:07:41 +0000
Message-ID: <414849.c2953195902@nixpkgs.nixlore.dev>
In-Reply-To: <414849@nixpkgs.nixlore.dev>
References: <414849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414849#issuecomment-2953195902
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 414849`
Commit: `e20fd8e2a86a56ef55af4e87343bb83cc389a293`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.jupyter-book
- python313Packages.jupyter-book.dist

  :white_check_mark: 12 packages built:

- nbqa
- nbqa.dist
- python312Packages.jupyter-book
- python312Packages.jupyter-book.dist
- python312Packages.jupytext
- python312Packages.jupytext.dist
- python312Packages.mkdocs-jupyter
- python312Packages.mkdocs-jupyter.dist
- python313Packages.jupytext
- python313Packages.jupytext.dist
- python313Packages.mkdocs-jupyter
- python313Packages.mkdocs-jupyter.dist

---
### `aarch64-linux`

  :x: 6 packages failed to build:

- python313Packages.jupyter-book
- python313Packages.jupyter-book.dist
- python313Packages.jupytext
- python313Packages.jupytext.dist
- python313Packages.mkdocs-jupyter
- python313Packages.mkdocs-jupyter.dist

  :white_check_mark: 8 packages built:

- nbqa
- nbqa.dist
- python312Packages.jupyter-book
- python312Packages.jupyter-book.dist
- python312Packages.jupytext
- python312Packages.jupytext.dist
- python312Packages.mkdocs-jupyter
- python312Packages.mkdocs-jupyter.dist

---
### `x86_64-darwin`

  :x: 2 packages failed to build:

- python313Packages.jupyter-book
- python313Packages.jupyter-book.dist

  :white_check_mark: 12 packages built:

- nbqa
- nbqa.dist
- python312Packages.jupyter-book
- python312Packages.jupyter-book.dist
- python312Packages.jupytext
- python312Packages.jupytext.dist
- python312Packages.mkdocs-jupyter
- python312Packages.mkdocs-jupyter.dist
- python313Packages.jupytext
- python313Packages.jupytext.dist
- python313Packages.mkdocs-jupyter
- python313Packages.mkdocs-jupyter.dist

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- python313Packages.jupyter-book
- python313Packages.jupyter-book.dist

  :white_check_mark: 12 packages built:

- nbqa
- nbqa.dist
- python312Packages.jupyter-book
- python312Packages.jupyter-book.dist
- python312Packages.jupytext
- python312Packages.jupytext.dist
- python312Packages.mkdocs-jupyter
- python312Packages.mkdocs-jupyter.dist
- python313Packages.jupytext
- python313Packages.jupytext.dist
- python313Packages.mkdocs-jupyter
- python313Packages.mkdocs-jupyter.dist

---

Error logs: `x86_64-linux`

python313Packages.jupyter-book
<pre>                            cm.unraisable.exc_type,
                            cm.unraisable.exc_value,
                            cm.unraisable.exc_traceback,
                        )
                    )
>                   warnings.warn(pytest.PytestUnraisableExceptionWarning(msg))
E                   pytest.PytestUnraisableExceptionWarning: Exception ignored in: <sqlite3.Connection object at 0x7fffecee3970>
E
E                   Traceback (most recent call last):
E                     File "/nix/store/cz82ars890mljsq23hmn9xl5f387d74p-python3.13-jinja2-3.1.6/lib/python3.13/site-packages/jinja2/nodes.py", line 140, in __init__
E                       for name, arg in zip(self.fields, fields):
E                                        ~~~^^^^^^^^^^^^^^^^^^^^^
E                   ResourceWarning: unclosed database in <sqlite3.Connection object at 0x7fffecee3970>

/nix/store/hkfyg5vls2farazb6vvvaqmnzdzi79xm-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/unraisableexception.py:85: PytestUnraisableExceptionWarning
----------------------------- Captured stdout call -----------------------------
/build/pytest-of-nixbld/pytest-0/popen-gw3/test_clean_html0/books/clean_cache
=========================== short test summary info ============================
FAILED tests/test_clean.py::test_clean_html - pytest.PytestUnraisableExceptionWarning: Exception ignored in: <sqlite3.Con...
========================= 1 failed, 26 passed in 4.89s =========================</pre>

---

Error logs: `x86_64-darwin`

python313Packages.jupyter-book
<pre>                            cm.unraisable.exc_type,
                            cm.unraisable.exc_value,
                            cm.unraisable.exc_traceback,
                        )
                    )
>                   warnings.warn(pytest.PytestUnraisableExceptionWarning(msg))
E                   pytest.PytestUnraisableExceptionWarning: Exception ignored in: <sqlite3.Connection object at 0x11286fd30>
E
E                   Traceback (most recent call last):
E                     File "/nix/store/c8z1kvfbxn5xwmyj2nzrsw9hhflsd296-python3.13-jinja2-3.1.6/lib/python3.13/site-packages/jinja2/nodes.py", line 165, in iter_fields
E                       yield name, getattr(self, name)
E                                   ~~~~~~~^^^^^^^^^^^^
E                   ResourceWarning: unclosed database in <sqlite3.Connection object at 0x11286fd30>

/nix/store/qkbfv4xiyp7xf5kl220bqry9dknglix4-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/unraisableexception.py:85: PytestUnraisableExceptionWarning
----------------------------- Captured stdout call -----------------------------
/private/tmp/nix-build-python3.13-jupyter-book-1.0.4.drv-0/pytest-of-_nixbld10/pytest-0/popen-gw3/test_clean_html0/books/clean_cache
=========================== short test summary info ============================
FAILED tests/test_clean.py::test_clean_html - pytest.PytestUnraisableExceptionWarning: Exception ignored in: <sqlite3.Con...
======================== 1 failed, 26 passed in 20.74s =========================</pre>

---

Error logs: `aarch64-darwin`

python313Packages.jupyter-book
<pre>                            cm.unraisable.exc_type,
                            cm.unraisable.exc_value,
                            cm.unraisable.exc_traceback,
                        )
                    )
>                   warnings.warn(pytest.PytestUnraisableExceptionWarning(msg))
E                   pytest.PytestUnraisableExceptionWarning: Exception ignored in: <sqlite3.Connection object at 0x10d88fd30>
E
E                   Traceback (most recent call last):
E                     File "/nix/store/i2sg8gq5443myn7im1x8ixbia4nmnldf-python3.13-jinja2-3.1.6/lib/python3.13/site-packages/jinja2/nodes.py", line 165, in iter_fields
E                       yield name, getattr(self, name)
E                                   ~~~~~~~^^^^^^^^^^^^
E                   ResourceWarning: unclosed database in <sqlite3.Connection object at 0x10d88fd30>

/nix/store/dilxc8d21dlqvzh3lgia4m7xppkr23sh-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/unraisableexception.py:85: PytestUnraisableExceptionWarning
----------------------------- Captured stdout call -----------------------------
/private/tmp/nix-build-python3.13-jupyter-book-1.0.4.drv-1/pytest-of-_nixbld12/pytest-0/popen-gw3/test_clean_html0/books/clean_cache
=========================== short test summary info ============================
FAILED tests/test_clean.py::test_clean_html - pytest.PytestUnraisableExceptionWarning: Exception ignored in: <sqlite3.Con...
========================= 1 failed, 26 passed in 6.53s =========================</pre>
