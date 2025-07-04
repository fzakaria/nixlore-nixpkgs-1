From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jupyter-docprovider: 2.0.2 -> 2.1.0
Date: Fri, 04 Jul 2025 13:57:54 +0000
Message-ID: <422422.c3036372399@nixpkgs.nixlore.dev>
In-Reply-To: <422422@nixpkgs.nixlore.dev>
References: <422422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422422#issuecomment-3036372399
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 422422`

Logs: https://github.com/GaetanLepage/nixpkgs-review-gha/actions/runs/16075245673

---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 8 packages built:

- python312Packages.jupyter-collaboration
- python312Packages.jupyter-collaboration.dist
- python312Packages.jupyter-docprovider
- python312Packages.jupyter-docprovider.dist
- python313Packages.jupyter-collaboration
- python313Packages.jupyter-collaboration.dist
- python313Packages.jupyter-docprovider
- python313Packages.jupyter-docprovider.dist

---
### `aarch64-linux` (sandbox = true)

  :x: 2 packages failed to build:

- python313Packages.jupyter-collaboration
- python313Packages.jupyter-collaboration.dist

  :white_check_mark: 6 packages built:

- python312Packages.jupyter-collaboration
- python312Packages.jupyter-collaboration.dist
- python312Packages.jupyter-docprovider
- python312Packages.jupyter-docprovider.dist
- python313Packages.jupyter-docprovider
- python313Packages.jupyter-docprovider.dist

---

Error logs: `aarch64-linux`

python313Packages.jupyter-collaboration
<pre>  see the appropriate new directories, set the environment variable
  `JUPYTER_PLATFORM_DIRS=1` and then run `jupyter --paths`.
  The use of platformdirs will be the default in `jupyter_core` v6
    from jupyter_core.paths import exists, is_file_hidden, is_hidden

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
============================= slowest 10 durations =============================
3.20s call     tests/test_documents.py::test_room_sequential_opening
1.53s call     tests/test_documents.py::test_dirty
0.69s call     tests/test_handlers.py::test_fork_handler
0.41s setup    tests/test_documents.py::test_room_sequential_opening
0.35s call     tests/test_handlers.py::test_room_handler_doc_client_should_cleanup_room_file
0.33s setup    tests/test_documents.py::test_room_concurrent_initialization
0.33s setup    tests/test_handlers.py::test_session_handler_should_create_session_id
0.30s call     tests/test_app.py::test_get_document_file_copy_is_independent
0.29s call     tests/test_app.py::test_get_document_notebook[True]
0.28s call     tests/test_documents.py::test_room_concurrent_initialization
=========================== short test summary info ============================
FAILED ../../../../nix/store/s6miiybvx9h9skqj7v3dx70dm36pfhy3-source/tests/test_documents.py::test_room_sequential_opening - assert 2.9508700370788574 < 1
=================== 1 failed, 29 passed, 1 warning in 11.30s ===================</pre>

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 8 packages built:

- python312Packages.jupyter-collaboration
- python312Packages.jupyter-collaboration.dist
- python312Packages.jupyter-docprovider
- python312Packages.jupyter-docprovider.dist
- python313Packages.jupyter-collaboration
- python313Packages.jupyter-collaboration.dist
- python313Packages.jupyter-docprovider
- python313Packages.jupyter-docprovider.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 8 packages built:

- python312Packages.jupyter-collaboration
- python312Packages.jupyter-collaboration.dist
- python312Packages.jupyter-docprovider
- python312Packages.jupyter-docprovider.dist
- python313Packages.jupyter-collaboration
- python313Packages.jupyter-collaboration.dist
- python313Packages.jupyter-docprovider
- python313Packages.jupyter-docprovider.dist
