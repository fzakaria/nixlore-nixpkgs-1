From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jupyter-collaboration: 4.0.2 -> 4.1.0
Date: Mon, 14 Jul 2025 08:42:38 +0000
Message-ID: <424994.c3068439605@nixpkgs.nixlore.dev>
In-Reply-To: <424994@nixpkgs.nixlore.dev>
References: <424994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424994#issuecomment-3068439605
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 424994`

Logs: https://github.com/GaetanLepage/nixpkgs-review-gha/actions/runs/16262125099

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.jupyter-collaboration
- python312Packages.jupyter-collaboration.dist
- python313Packages.jupyter-collaboration
- python313Packages.jupyter-collaboration.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.jupyter-collaboration
- python312Packages.jupyter-collaboration.dist
- python313Packages.jupyter-collaboration
- python313Packages.jupyter-collaboration.dist

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python313Packages.jupyter-collaboration
- python313Packages.jupyter-collaboration.dist

  :white_check_mark: 2 packages built:

- python312Packages.jupyter-collaboration
- python312Packages.jupyter-collaboration.dist

---

Error logs: `x86_64-darwin`

python313Packages.jupyter-collaboration
<pre>  see the appropriate new directories, set the environment variable
  `JUPYTER_PLATFORM_DIRS=1` and then run `jupyter --paths`.
  The use of platformdirs will be the default in `jupyter_core` v6
    from jupyter_core.paths import exists, is_file_hidden, is_hidden

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
============================= slowest 10 durations =============================
1.55s call     tests/test_documents.py::test_dirty
0.66s call     tests/test_handlers.py::test_fork_handler
0.53s setup    tests/test_app.py::test_default_settings
0.20s call     tests/test_app.py::test_get_document_notebook[True]
0.17s call     tests/test_app.py::test_get_document_file[True]
0.16s call     tests/test_loaders.py::test_FileLoader_with_watcher
0.16s call     tests/test_rooms.py::test_undefined_save_delay_should_not_save_content_after_document_change
0.16s call     tests/test_rooms.py::test_should_save_content_when_at_least_one_client_has_autosave_enabled
0.16s call     tests/test_rooms.py::test_should_not_save_content_when_all_clients_have_autosave_disabled
0.16s call     tests/test_rooms.py::test_defined_save_delay_should_save_content_after_document_change
=========================== short test summary info ============================
FAILED ../../../../../store/zdqspc85iin35fy76xymkiwhipdnh4ai-source/tests/test_handlers.py::test_room_handler_doc_client_should_cleanup_room_file - httpx.ConnectError: All connection attempts failed
=================== 1 failed, 31 passed, 1 warning in 6.76s ====================</pre>

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python312Packages.jupyter-collaboration
- python312Packages.jupyter-collaboration.dist
- python313Packages.jupyter-collaboration
- python313Packages.jupyter-collaboration.dist
