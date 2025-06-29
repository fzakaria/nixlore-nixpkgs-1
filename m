From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pycrdt-websocket: 0.15.5 -> 0.16.0
Date: Sun, 29 Jun 2025 12:27:33 +0000
Message-ID: <415782.c3016651012@nixpkgs.nixlore.dev>
In-Reply-To: <415782@nixpkgs.nixlore.dev>
References: <415782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415782#issuecomment-3016651012
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 415782`

Logs: https://github.com/GaetanLepage/nixpkgs-review-gha/actions/runs/15955165926

---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 16 packages built:

- python312Packages.jupyter-collaboration
- python312Packages.jupyter-collaboration.dist
- python312Packages.jupyter-server-ydoc
- python312Packages.jupyter-server-ydoc.dist
- python312Packages.pycrdt-store
- python312Packages.pycrdt-store.dist
- python312Packages.pycrdt-websocket
- python312Packages.pycrdt-websocket.dist
- python313Packages.jupyter-collaboration
- python313Packages.jupyter-collaboration.dist
- python313Packages.jupyter-server-ydoc
- python313Packages.jupyter-server-ydoc.dist
- python313Packages.pycrdt-store
- python313Packages.pycrdt-store.dist
- python313Packages.pycrdt-websocket
- python313Packages.pycrdt-websocket.dist

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 16 packages built:

- python312Packages.jupyter-collaboration
- python312Packages.jupyter-collaboration.dist
- python312Packages.jupyter-server-ydoc
- python312Packages.jupyter-server-ydoc.dist
- python312Packages.pycrdt-store
- python312Packages.pycrdt-store.dist
- python312Packages.pycrdt-websocket
- python312Packages.pycrdt-websocket.dist
- python313Packages.jupyter-collaboration
- python313Packages.jupyter-collaboration.dist
- python313Packages.jupyter-server-ydoc
- python313Packages.jupyter-server-ydoc.dist
- python313Packages.pycrdt-store
- python313Packages.pycrdt-store.dist
- python313Packages.pycrdt-websocket
- python313Packages.pycrdt-websocket.dist

---
### `x86_64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python312Packages.jupyter-collaboration
- python312Packages.jupyter-collaboration.dist
- python313Packages.jupyter-collaboration
- python313Packages.jupyter-collaboration.dist

  :white_check_mark: 12 packages built:

- python312Packages.jupyter-server-ydoc
- python312Packages.jupyter-server-ydoc.dist
- python312Packages.pycrdt-store
- python312Packages.pycrdt-store.dist
- python312Packages.pycrdt-websocket
- python312Packages.pycrdt-websocket.dist
- python313Packages.jupyter-server-ydoc
- python313Packages.jupyter-server-ydoc.dist
- python313Packages.pycrdt-store
- python313Packages.pycrdt-store.dist
- python313Packages.pycrdt-websocket
- python313Packages.pycrdt-websocket.dist

---

Error logs: `x86_64-darwin`

python312Packages.jupyter-collaboration
<pre>  see the appropriate new directories, set the environment variable
  `JUPYTER_PLATFORM_DIRS=1` and then run `jupyter --paths`.
  The use of platformdirs will be the default in `jupyter_core` v6
    from jupyter_core.paths import exists, is_file_hidden, is_hidden

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
============================= slowest 10 durations =============================
1.54s call     tests/test_documents.py::test_dirty
0.63s call     tests/test_handlers.py::test_fork_handler
0.25s call     tests/test_handlers.py::test_room_handler_doc_client_should_cleanup_room_file
0.22s call     tests/test_app.py::test_get_document_notebook[True]
0.19s setup    tests/test_app.py::test_default_settings
0.18s call     tests/test_app.py::test_get_document_file[False]
0.17s call     tests/test_app.py::test_get_document_notebook[False]
0.16s call     tests/test_handlers.py::test_room_handler_doc_client_should_connect
0.16s call     tests/test_app.py::test_get_document_file_copy_is_independent
0.16s call     tests/test_handlers.py::test_room_handler_doc_client_should_emit_awareness_event
=========================== short test summary info ============================
FAILED ../../../../../../nix/store/s6miiybvx9h9skqj7v3dx70dm36pfhy3-source/tests/test_app.py::test_get_document_file[True] - PermissionError: [Errno 1] Operation not permitted
=================== 1 failed, 29 passed, 1 warning in 6.44s ====================</pre>

python313Packages.jupyter-collaboration
<pre>  see the appropriate new directories, set the environment variable
  `JUPYTER_PLATFORM_DIRS=1` and then run `jupyter --paths`.
  The use of platformdirs will be the default in `jupyter_core` v6
    from jupyter_core.paths import exists, is_file_hidden, is_hidden

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
============================= slowest 10 durations =============================
1.54s call     tests/test_documents.py::test_dirty
0.64s call     tests/test_handlers.py::test_fork_handler
0.25s call     tests/test_handlers.py::test_room_handler_doc_client_should_cleanup_room_file
0.21s call     tests/test_app.py::test_get_document_notebook[True]
0.20s setup    tests/test_app.py::test_default_settings
0.17s call     tests/test_app.py::test_get_document_file[False]
0.16s call     tests/test_app.py::test_get_document_notebook[False]
0.16s call     tests/test_app.py::test_get_document_file_copy_is_independent
0.16s call     tests/test_handlers.py::test_room_handler_doc_client_should_emit_awareness_event
0.16s call     tests/test_handlers.py::test_room_handler_doc_client_should_connect
=========================== short test summary info ============================
FAILED ../../../../../../nix/store/s6miiybvx9h9skqj7v3dx70dm36pfhy3-source/tests/test_app.py::test_get_document_file[True] - httpx.ConnectError: All connection attempts failed
=================== 1 failed, 29 passed, 1 warning in 6.51s ====================</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python313Packages.jupyter-collaboration
- python313Packages.jupyter-collaboration.dist

  :white_check_mark: 14 packages built:

- python312Packages.jupyter-collaboration
- python312Packages.jupyter-collaboration.dist
- python312Packages.jupyter-server-ydoc
- python312Packages.jupyter-server-ydoc.dist
- python312Packages.pycrdt-store
- python312Packages.pycrdt-store.dist
- python312Packages.pycrdt-websocket
- python312Packages.pycrdt-websocket.dist
- python313Packages.jupyter-server-ydoc
- python313Packages.jupyter-server-ydoc.dist
- python313Packages.pycrdt-store
- python313Packages.pycrdt-store.dist
- python313Packages.pycrdt-websocket
- python313Packages.pycrdt-websocket.dist

---

Error logs: `aarch64-darwin`

python313Packages.jupyter-collaboration
<pre>  see the appropriate new directories, set the environment variable
  `JUPYTER_PLATFORM_DIRS=1` and then run `jupyter --paths`.
  The use of platformdirs will be the default in `jupyter_core` v6
    from jupyter_core.paths import exists, is_file_hidden, is_hidden

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
============================= slowest 10 durations =============================
1.52s call     tests/test_documents.py::test_dirty
0.57s call     tests/test_handlers.py::test_fork_handler
0.19s call     tests/test_handlers.py::test_room_handler_doc_client_should_cleanup_room_file
0.16s call     tests/test_rooms.py::test_undefined_save_delay_should_not_save_content_after_document_change
0.15s call     tests/test_rooms.py::test_defined_save_delay_should_save_content_after_document_change
0.15s call     tests/test_loaders.py::test_FileLoaderMapping_with_watcher
0.15s call     tests/test_loaders.py::test_FileLoader_with_watcher
0.15s call     tests/test_app.py::test_get_document_notebook[True]
0.13s call     tests/test_app.py::test_get_document_file[True]
0.13s call     tests/test_app.py::test_get_document_file[False]
=========================== short test summary info ============================
FAILED ../../../../../../nix/store/s6miiybvx9h9skqj7v3dx70dm36pfhy3-source/tests/test_handlers.py::test_room_handler_doc_client_should_connect - httpx.ConnectError: All connection attempts failed
=================== 1 failed, 29 passed, 1 warning in 4.77s ====================</pre>
