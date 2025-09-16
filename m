From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ubelt: 1.3.6 -> 1.3.7
Date: Tue, 16 Sep 2025 21:06:43 +0000
Message-ID: <417891.c3300354104@nixpkgs.nixlore.dev>
In-Reply-To: <417891@nixpkgs.nixlore.dev>
References: <417891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417891#issuecomment-3300354104
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 417891`
Commit: [`eaec9c0244d0e38c1c0be3d6512820484da146a1`](https://github.com/NixOS/nixpkgs/commit/eaec9c0244d0e38c1c0be3d6512820484da146a1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/eaec9c0244d0e38c1c0be3d6512820484da146a1..pull/417891/head))
Merge: [`c4b6039258dbf3986fc166540c5f44e0a28f5e16`](https://github.com/NixOS/nixpkgs/commit/c4b6039258dbf3986fc166540c5f44e0a28f5e16)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/17778744786

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python312Packages.line-profiler
- python312Packages.line-profiler.dist
- python313Packages.line-profiler
- python313Packages.line-profiler.dist

  :white_check_mark: 4 packages built:

- python312Packages.ubelt
- python312Packages.ubelt.dist
- python313Packages.ubelt
- python313Packages.ubelt.dist

---

Error logs: `x86_64-linux`

python312Packages.line-profiler
<pre>                    replace(part) for part in dir_in.relative_to(source).parts))
                dir_out.mkdir(exist_ok=True)
                file_in = dir_in / fname
                file_out = dir_out / replace(fname)
                file_out.write_text(replace(file_in.read_text()))
        # There should only be one Cython source file
&gt;       cython_source, = tmp_path.glob(&#x27;*.pyx&#x27;)
        ^^^^^^^^^^^^^^
E       ValueError: not enough values to unpack (expected 1, got 0)

tests/test_cython.py:57: ValueError
=============================== warnings summary ===============================
tests/test_ipython.py::TestIPython::test_init
  /nix/store/cng592bj47173fl51yf4wny8ldgli89q-python3.12-ipython-9.4.0/lib/python3.12/site-packages/IPython/paths.py:66: UserWarning: IPython parent &#x27;/homeless-shelter&#x27; is not a writable location, using a temp directory.
    warn(&quot;IPython parent &#x27;{0}&#x27; is not a writable location,&quot;

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/test_cython.py::test_recover_cython_source - ValueError: not enough values to unpack (expected 1, got 0)
============= 224 passed, 2 skipped, 1 warning, 1 error in 36.56s ==============</pre>

python313Packages.line-profiler
<pre>                dir_out.mkdir(exist_ok=True)
                file_in = dir_in / fname
                file_out = dir_out / replace(fname)
                file_out.write_text(replace(file_in.read_text()))
        # There should only be one Cython source file
&gt;       cython_source, = tmp_path.glob(&#x27;*.pyx&#x27;)
        ^^^^^^^^^^^^^^
E       ValueError: not enough values to unpack (expected 1, got 0)

tests/test_cython.py:57: ValueError
=============================== warnings summary ===============================
tests/test_ipython.py::TestIPython::test_init
  /nix/store/09fprwny4hwqx70nbzanz2g15h5gk3jm-python3.13-ipython-9.4.0/lib/python3.13/site-packages/IPython/paths.py:66: UserWarning: IPython parent &#x27;/homeless-shelter&#x27; is not a writable location, using a temp directory.
    warn(&quot;IPython parent &#x27;{0}&#x27; is not a writable location,&quot;

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/test_cython.py::test_recover_cython_source - ValueError: not enough values to unpack (expected 1, got 0)
ERROR tests/test_cython.py::test_profile_cython_source - ValueError: not enough values to unpack (expected 1, got 0)
============= 224 passed, 1 skipped, 1 warning, 2 errors in 34.62s =============</pre>

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python312Packages.line-profiler
- python312Packages.line-profiler.dist
- python313Packages.line-profiler
- python313Packages.line-profiler.dist

  :white_check_mark: 4 packages built:

- python312Packages.ubelt
- python312Packages.ubelt.dist
- python313Packages.ubelt
- python313Packages.ubelt.dist

---

Error logs: `aarch64-linux`

python312Packages.line-profiler
<pre>                    replace(part) for part in dir_in.relative_to(source).parts))
                dir_out.mkdir(exist_ok=True)
                file_in = dir_in / fname
                file_out = dir_out / replace(fname)
                file_out.write_text(replace(file_in.read_text()))
        # There should only be one Cython source file
&gt;       cython_source, = tmp_path.glob(&#x27;*.pyx&#x27;)
        ^^^^^^^^^^^^^^
E       ValueError: not enough values to unpack (expected 1, got 0)

tests/test_cython.py:57: ValueError
=============================== warnings summary ===============================
tests/test_ipython.py::TestIPython::test_init
  /nix/store/mm0kdssi2mppspc9jkz0k66kglyar0bd-python3.12-ipython-9.4.0/lib/python3.12/site-packages/IPython/paths.py:66: UserWarning: IPython parent &#x27;/homeless-shelter&#x27; is not a writable location, using a temp directory.
    warn(&quot;IPython parent &#x27;{0}&#x27; is not a writable location,&quot;

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/test_cython.py::test_recover_cython_source - ValueError: not enough values to unpack (expected 1, got 0)
============= 224 passed, 2 skipped, 1 warning, 1 error in 25.28s ==============</pre>

python313Packages.line-profiler
<pre>                dir_out.mkdir(exist_ok=True)
                file_in = dir_in / fname
                file_out = dir_out / replace(fname)
                file_out.write_text(replace(file_in.read_text()))
        # There should only be one Cython source file
&gt;       cython_source, = tmp_path.glob(&#x27;*.pyx&#x27;)
        ^^^^^^^^^^^^^^
E       ValueError: not enough values to unpack (expected 1, got 0)

tests/test_cython.py:57: ValueError
=============================== warnings summary ===============================
tests/test_ipython.py::TestIPython::test_init
  /nix/store/yqfl89b1r9py68njgnnxb576gy8bxiqx-python3.13-ipython-9.4.0/lib/python3.13/site-packages/IPython/paths.py:66: UserWarning: IPython parent &#x27;/homeless-shelter&#x27; is not a writable location, using a temp directory.
    warn(&quot;IPython parent &#x27;{0}&#x27; is not a writable location,&quot;

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/test_cython.py::test_recover_cython_source - ValueError: not enough values to unpack (expected 1, got 0)
ERROR tests/test_cython.py::test_profile_cython_source - ValueError: not enough values to unpack (expected 1, got 0)
============= 224 passed, 1 skipped, 1 warning, 2 errors in 24.50s =============</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python312Packages.line-profiler
- python312Packages.line-profiler.dist
- python313Packages.line-profiler
- python313Packages.line-profiler.dist

  :white_check_mark: 4 packages built:

- python312Packages.ubelt
- python312Packages.ubelt.dist
- python313Packages.ubelt
- python313Packages.ubelt.dist

---

Error logs: `x86_64-darwin`

python312Packages.line-profiler
<pre>                    replace(part) for part in dir_in.relative_to(source).parts))
                dir_out.mkdir(exist_ok=True)
                file_in = dir_in / fname
                file_out = dir_out / replace(fname)
                file_out.write_text(replace(file_in.read_text()))
        # There should only be one Cython source file
&gt;       cython_source, = tmp_path.glob(&#x27;*.pyx&#x27;)
        ^^^^^^^^^^^^^^
E       ValueError: not enough values to unpack (expected 1, got 0)

tests/test_cython.py:57: ValueError
=============================== warnings summary ===============================
tests/test_ipython.py::TestIPython::test_init
  /nix/store/9lynxgmj7vrb5rd2wm6pb8pl8kccbymk-python3.12-ipython-9.4.0/lib/python3.12/site-packages/IPython/paths.py:66: UserWarning: IPython parent &#x27;/homeless-shelter&#x27; is not a writable location, using a temp directory.
    warn(&quot;IPython parent &#x27;{0}&#x27; is not a writable location,&quot;

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/test_cython.py::test_recover_cython_source - ValueError: not enough values to unpack (expected 1, got 0)
======== 224 passed, 2 skipped, 1 warning, 1 error in 91.06s (0:01:31) =========</pre>

python313Packages.line-profiler
<pre>                dir_out.mkdir(exist_ok=True)
                file_in = dir_in / fname
                file_out = dir_out / replace(fname)
                file_out.write_text(replace(file_in.read_text()))
        # There should only be one Cython source file
&gt;       cython_source, = tmp_path.glob(&#x27;*.pyx&#x27;)
        ^^^^^^^^^^^^^^
E       ValueError: not enough values to unpack (expected 1, got 0)

tests/test_cython.py:57: ValueError
=============================== warnings summary ===============================
tests/test_ipython.py::TestIPython::test_init
  /nix/store/b4pl9i43arr94mhwx1kykr92n12x0szv-python3.13-ipython-9.4.0/lib/python3.13/site-packages/IPython/paths.py:66: UserWarning: IPython parent &#x27;/homeless-shelter&#x27; is not a writable location, using a temp directory.
    warn(&quot;IPython parent &#x27;{0}&#x27; is not a writable location,&quot;

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/test_cython.py::test_recover_cython_source - ValueError: not enough values to unpack (expected 1, got 0)
ERROR tests/test_cython.py::test_profile_cython_source - ValueError: not enough values to unpack (expected 1, got 0)
======== 224 passed, 1 skipped, 1 warning, 2 errors in 89.63s (0:01:29) ========</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python312Packages.line-profiler
- python312Packages.line-profiler.dist
- python313Packages.line-profiler
- python313Packages.line-profiler.dist

  :white_check_mark: 4 packages built:

- python312Packages.ubelt
- python312Packages.ubelt.dist
- python313Packages.ubelt
- python313Packages.ubelt.dist

---

Error logs: `aarch64-darwin`

python312Packages.line-profiler
<pre>                    replace(part) for part in dir_in.relative_to(source).parts))
                dir_out.mkdir(exist_ok=True)
                file_in = dir_in / fname
                file_out = dir_out / replace(fname)
                file_out.write_text(replace(file_in.read_text()))
        # There should only be one Cython source file
&gt;       cython_source, = tmp_path.glob(&#x27;*.pyx&#x27;)
        ^^^^^^^^^^^^^^
E       ValueError: not enough values to unpack (expected 1, got 0)

tests/test_cython.py:57: ValueError
=============================== warnings summary ===============================
tests/test_ipython.py::TestIPython::test_init
  /nix/store/hy5k2dbi840aabzgzapc61a9kdwaffav-python3.12-ipython-9.4.0/lib/python3.12/site-packages/IPython/paths.py:66: UserWarning: IPython parent &#x27;/homeless-shelter&#x27; is not a writable location, using a temp directory.
    warn(&quot;IPython parent &#x27;{0}&#x27; is not a writable location,&quot;

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/test_cython.py::test_recover_cython_source - ValueError: not enough values to unpack (expected 1, got 0)
============= 224 passed, 2 skipped, 1 warning, 1 error in 40.12s ==============</pre>

python313Packages.line-profiler
<pre>                dir_out.mkdir(exist_ok=True)
                file_in = dir_in / fname
                file_out = dir_out / replace(fname)
                file_out.write_text(replace(file_in.read_text()))
        # There should only be one Cython source file
&gt;       cython_source, = tmp_path.glob(&#x27;*.pyx&#x27;)
        ^^^^^^^^^^^^^^
E       ValueError: not enough values to unpack (expected 1, got 0)

tests/test_cython.py:57: ValueError
=============================== warnings summary ===============================
tests/test_ipython.py::TestIPython::test_init
  /nix/store/hmrk78sv5ib7p1b2gqrqf2anmsyinah8-python3.13-ipython-9.4.0/lib/python3.13/site-packages/IPython/paths.py:66: UserWarning: IPython parent &#x27;/homeless-shelter&#x27; is not a writable location, using a temp directory.
    warn(&quot;IPython parent &#x27;{0}&#x27; is not a writable location,&quot;

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/test_cython.py::test_recover_cython_source - ValueError: not enough values to unpack (expected 1, got 0)
ERROR tests/test_cython.py::test_profile_cython_source - ValueError: not enough values to unpack (expected 1, got 0)
============= 224 passed, 1 skipped, 1 warning, 2 errors in 39.22s =============</pre>
