From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.python-lsp-server: 1.12.2 -> 1.13.0
Date: Wed, 09 Jul 2025 17:08:37 +0000
Message-ID: <423602.c3053389552@nixpkgs.nixlore.dev>
In-Reply-To: <423602@nixpkgs.nixlore.dev>
References: <423602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423602#issuecomment-3053389552
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 423602`

Logs: https://github.com/GaetanLepage/nixpkgs-review-gha/actions/runs/16175580419

---
### `x86_64-linux`

  :white_check_mark: 40 packages built:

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
### `aarch64-linux`

  :white_check_mark: 40 packages built:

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
<pre>  /nix/build/nix-build-python3.12-python-lsp-server-1.13.0.drv-0/source/pylsp/plugins/preload_imports.py:73: DeprecationWarning: 'audioop' is deprecated and slated for removal in Python 3.13
    __import__(mod_name)

test/plugins/test_completion.py::test_rope_completion
  /nix/store/b84nxjd7wp2mcihm9gvihv9plci8s47z-python3.12-rope-1.13.0/lib/python3.12/site-packages/rope/base/libutils.py:35: DeprecationWarning: relative is deprecated
    return relative(project.address, path)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
- generated xml file: /nix/build/nix-build-python3.12-python-lsp-server-1.13.0.drv-0/source/pytest.xml -
===Flaky Test Report===

test_not_exit_without_check_parent_process_flag passed 1 out of the required 1 times. Success!
test_missing_message passed 1 out of the required 1 times. Success!
test_debounce passed 1 out of the required 1 times. Success!
test_debounce_keyed_by passed 1 out of the required 1 times. Success!

===End Flaky Test Report===
=========================== short test summary info ============================
FAILED test/plugins/test_autoimport.py::test_autoimport_code_actions_and_completions_for_notebook_document - TimeoutError
= 1 failed, 193 passed, 9 skipped, 2 deselected, 10 warnings in 106.09s (0:01:46) =</pre>

python313Packages.python-lsp-server
<pre>=========================== short test summary info ============================
FAILED test/plugins/test_autoimport.py::test_autoimport_code_actions_and_completions_for_notebook_document - TimeoutError
= 1 failed, 193 passed, 9 skipped, 2 deselected, 9 warnings in 102.01s (0:01:42) =
2025-07-09 17:07:35,718 UTC - DEBUG - pylsp.config.config -   pylsp_lint [hook]
      config: <pylsp.config.config.Config object at 0x14cd1cf50>
      workspace: <pylsp.workspace.Workspace object at 0x14ccad1d0>
      document: file:///nix/build/nix-build-python3.13-python-lsp-server-1.13.0.drv-0/pytest-of-_nixbld1/pytest-0/test_multiple_workspaces0/workspace2/file1.py
      is_saved: True

2025-07-09 17:07:35,719 UTC - DEBUG - pylsp.config.config - Got user config from PyCodeStyleConfig: {}
2025-07-09 17:07:35,719 UTC - DEBUG - pylsp.config.config - Got project config from PyCodeStyleConfig: {}
2025-07-09 17:07:35,719 UTC - DEBUG - pylsp.config.config - With configuration: {'rope': {'extensionModules': ['OpenGL', 'PIL', 'array', 'audioop', 'binascii', 'cPickle', 'cStringIO', 'cmath', 'collections', 'datetime', 'errno', 'exceptions', 'gc', 'imageop', 'imp', 'itertools', 'marshal', 'math', 'matplotlib', 'mmap', 'mpmath', 'msvcrt', 'networkx', 'nose', 'nt', 'numpy', 'operator', 'os', 'os.path', 'pandas', 'parser', 'rgbimg', 'scipy', 'signal', 'skimage', 'sklearn', 'statsmodels', 'strop', 'sympy', 'sys', 'thread', 'time', 'wx', 'xxsubtype', 'zipimport', 'zlib']}, 'plugins': {'pylint': {'enabled': False, 'args': [], 'executable': None}, 'pydocstyle': {'enabled': False}, 'rope_autoimport': {'enabled': False, 'memory': False, 'completions': {'enabled': True}, 'code_actions': {'enabled': True}}, 'flake8': {'enabled': False}, 'preload': {'modules': ['OpenGL', 'PIL', 'array', 'audioop', 'binascii', 'cPickle', 'cStringIO', 'cmath', 'collections', 'datetime', 'errno', 'exceptions', 'gc', 'imageop', 'imp', 'itertools', 'marshal', 'math', 'matplotlib', 'mmap', 'mpmath', 'msvcrt', 'networkx', 'nose', 'nt', 'numpy', 'operator', 'os', 'os.path', 'pandas', 'parser', 'rgbimg', 'scipy', 'signal', 'skimage', 'sklearn', 'statsmodels', 'strop', 'sympy', 'sys', 'thread', 'time', 'wx', 'xxsubtype', 'zipimport', 'zlib']}, 'rope_completion': {'enabled': False, 'eager': False}}}
2025-07-09 17:07:35,720 UTC - DEBUG - pylsp.plugins.pycodestyle_lint - Got pycodestyle settings: {}
2025-07-09 17:07:35,721 UTC - DEBUG - pylsp.config.config - Got user config from PyCodeStyleConfig: {}
2025-07-09 17:07:35,721 UTC - DEBUG - pylsp.config.config - Got project config from PyCodeStyleConfig: {}
2025-07-09 17:07:35,721 UTC - DEBUG - pylsp.config.config - With configuration: {'rope': {'extensionModules': ['OpenGL', 'PIL', 'array', 'audioop', 'binascii', 'cPickle', 'cStringIO', 'cmath', 'collections', 'datetime', 'errno', 'exceptions', 'gc', 'imageop', 'imp', 'itertools', 'marshal', 'math', 'matplotlib', 'mmap', 'mpmath', 'msvcrt', 'networkx', 'nose', 'nt', 'numpy', 'operator', 'os', 'os.path', 'pandas', 'parser', 'rgbimg', 'scipy', 'signal', 'skimage', 'sklearn', 'statsmodels', 'strop', 'sympy', 'sys', 'thread', 'time', 'wx', 'xxsubtype', 'zipimport', 'zlib']}, 'plugins': {'pylint': {'enabled': False, 'args': [], 'executable': None}, 'pydocstyle': {'enabled': False}, 'rope_autoimport': {'enabled': False, 'memory': False, 'completions': {'enabled': True}, 'code_actions': {'enabled': True}}, 'flake8': {'enabled': False}, 'preload': {'modules': ['OpenGL', 'PIL', 'array', 'audioop', 'binascii', 'cPickle', 'cStringIO', 'cmath', 'collections', 'datetime', 'errno', 'exceptions', 'gc', 'imageop', 'imp', 'itertools', 'marshal', 'math', 'matplotlib', 'mmap', 'mpmath', 'msvcrt', 'networkx', 'nose', 'nt', 'numpy', 'operator', 'os', 'os.path', 'pandas', 'parser', 'rgbimg', 'scipy', 'signal', 'skimage', 'sklearn', 'statsmodels', 'strop', 'sympy', 'sys', 'thread', 'time', 'wx', 'xxsubtype', 'zipimport', 'zlib']}, 'rope_completion': {'enabled': False, 'eager': False}}}
2025-07-09 17:07:35,721 UTC - DEBUG - pylsp.plugins.mccabe_lint - Running mccabe lint with threshold: 15
2025-07-09 17:07:35,722 UTC - DEBUG - pylsp.config.config -   finish pylsp_lint --> [[{'source': 'pyflakes', 'range': {'start': {'line': 0, 'character': 0}, 'end': {'line': 0, 'character': 10}}, 'message': "'sys' imported but unused", 'severity': 2}], [{'source': 'pycodestyle', 'range': {'start': {'line': 0, 'character': 10}, 'end': {'line': 0, 'character': 10}}, 'message': 'W292 no newline at end of file', 'code': 'W292', 'severity': 2}], []] [hook]

2025-07-09 17:07:35,722 UTC - DEBUG - pylsp_jsonrpc.endpoint - Sending notification: textDocument/publishDiagnostics {'uri': 'file:///nix/build/nix-build-python3.13-python-lsp-server-1.13.0.drv-0/pytest-of-_nixbld1/pytest-0/test_multiple_workspaces0/workspace2/file1.py', 'diagnostics': [{'source': 'pyflakes', 'range': {'start': {'line': 0, 'character': 0}, 'end': {'line': 0, 'character': 10}}, 'message': "'sys' imported but unused", 'severity': 2}, {'source': 'pycodestyle', 'range': {'start': {'line': 0, 'character': 10}, 'end': {'line': 0, 'character': 10}}, 'message': 'W292 no newline at end of file', 'code': 'W292', 'severity': 2}], 'version': 1}</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python312Packages.pylsp-mypy
- python312Packages.pylsp-mypy.dist
- python313Packages.pylsp-mypy
- python313Packages.pylsp-mypy.dist

  :white_check_mark: 32 packages built:

- python312Packages.pyls-flake8
- python312Packages.pyls-flake8.dist
- python312Packages.pyls-isort
- python312Packages.pyls-isort.dist
- python312Packages.pyls-memestra
- python312Packages.pyls-memestra.dist
- python312Packages.pyls-spyder
- python312Packages.pyls-spyder.dist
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

python312Packages.pylsp-mypy
<pre>
        assert not statusFile.exists()

        try:
            plugin.pylsp_lint(
                config=config,
                workspace=workspace,
                document=document,
                is_saved=False,
            )

>           assert statusFile.exists()
E           AssertionError: assert False
E            +  where False = exists()
E            +    where exists = local('/nix/build/nix-build-python3.12-pylsp-mypy-0.7.0.drv-0/pytest-of-_nixbld3/pytest-0/test_dmypy_status_file0/.custom_dmypy_status_file.json').exists

test/test_plugin.py:290: AssertionError
=========================== short test summary info ============================
FAILED test/test_plugin.py::test_dmypy_status_file - AssertionError: assert False
================= 1 failed, 38 passed, 1 deselected in 13.59s ==================</pre>

python313Packages.pylsp-mypy
<pre>
        assert not statusFile.exists()

        try:
            plugin.pylsp_lint(
                config=config,
                workspace=workspace,
                document=document,
                is_saved=False,
            )

>           assert statusFile.exists()
E           AssertionError: assert False
E            +  where False = exists()
E            +    where exists = local('/nix/build/nix-build-python3.13-pylsp-mypy-0.7.0.drv-0/pytest-of-_nixbld2/pytest-0/test_dmypy_status_file0/.custom_dmypy_status_file.json').exists

test/test_plugin.py:290: AssertionError
=========================== short test summary info ============================
FAILED test/test_plugin.py::test_dmypy_status_file - AssertionError: assert False
================= 1 failed, 38 passed, 1 deselected in 13.36s ==================</pre>
