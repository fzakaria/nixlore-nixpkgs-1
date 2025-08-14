From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki: 25.02.5 -> 25.07.5
Date: Thu, 14 Aug 2025 15:40:55 +0000
Message-ID: <425219.c3188914488@nixpkgs.nixlore.dev>
In-Reply-To: <425219@nixpkgs.nixlore.dev>
References: <425219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425219#issuecomment-3188914488
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 425219`

Logs: https://github.com/eljamm/nixpkgs-review-gha/actions/runs/16965842681

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- ki
- ki.dist

  :white_check_mark: 6 packages built:

- anki
- anki-sync-server
- anki.doc
- anki.man
- mnemosyne
- mnemosyne.dist

---

Error logs: `x86_64-linux`

ki
<pre>Hunk #5 succeeded at 1619 (offset -2 lines).
patching file tests/test_integration.py
patching file tests/test_ki.py
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...

Traceback (most recent call last):
  File "/nix/store/v876mv91d99rryq08wldavpvfkk9mj41-python3.13-pyproject-hooks-1.2.0/lib/python3.13/site-packages/pyproject_hooks/_impl.py", line 402, in _call_hook
    raise BackendUnavailable(
    ...<4 lines>...
    )
pyproject_hooks._impl.BackendUnavailable: Cannot import 'setuptools.build_meta'

ERROR Backend 'setuptools.build_meta:__legacy__' is not available.</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- ki
- ki.dist

  :white_check_mark: 6 packages built:

- anki
- anki-sync-server
- anki.doc
- anki.man
- mnemosyne
- mnemosyne.dist

---

Error logs: `aarch64-linux`

ki
<pre>Hunk #5 succeeded at 1619 (offset -2 lines).
patching file tests/test_integration.py
patching file tests/test_ki.py
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...

Traceback (most recent call last):
  File "/nix/store/igymjxbng76fwbmdjjj4zjm9libbjhma-python3.13-pyproject-hooks-1.2.0/lib/python3.13/site-packages/pyproject_hooks/_impl.py", line 402, in _call_hook
    raise BackendUnavailable(
    ...<4 lines>...
    )
pyproject_hooks._impl.BackendUnavailable: Cannot import 'setuptools.build_meta'

ERROR Backend 'setuptools.build_meta:__legacy__' is not available.</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- anki-sync-server

---

Error logs: `x86_64-darwin`

anki-sync-server
<pre>    sync::collection::tests::invalid_uploads_should_be_handled
    sync::collection::tests::meta
    sync::collection::tests::meta_redirect_is_handled
    sync::collection::tests::new_syncs_cancel_old_ones
    sync::collection::tests::sanity_check_should_roll_back_and_force_full_sync
    sync::collection::tests::string_grave_ids_are_handled
    sync::collection::tests::sync_errors_should_prompt_db_check
    sync::collection::tests::sync_roundtrip
    sync::http_client::io_monitor::test::delay_before_reply_fails
    sync::http_client::io_monitor::test::http_success
    sync::media::tests::begin_supports_get
    sync::media::tests::begin_supports_version_in_form
    sync::media::tests::legacy_session_key_works
    sync::media::tests::media_roundtrip
    sync::media::tests::parallel_requests
    sync::media::tests::sanity_check

test result: FAILED. 286 passed; 18 failed; 0 ignored; 0 measured; 1 filtered out; finished in 5.18s

error: test failed, to rerun pass `-p anki --lib`</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- anki-sync-server

---

Error logs: `aarch64-darwin`

anki-sync-server
<pre>    sync::collection::tests::invalid_uploads_should_be_handled
    sync::collection::tests::meta
    sync::collection::tests::meta_redirect_is_handled
    sync::collection::tests::new_syncs_cancel_old_ones
    sync::collection::tests::sanity_check_should_roll_back_and_force_full_sync
    sync::collection::tests::string_grave_ids_are_handled
    sync::collection::tests::sync_errors_should_prompt_db_check
    sync::collection::tests::sync_roundtrip
    sync::http_client::io_monitor::test::delay_before_reply_fails
    sync::http_client::io_monitor::test::http_success
    sync::media::tests::begin_supports_get
    sync::media::tests::begin_supports_version_in_form
    sync::media::tests::legacy_session_key_works
    sync::media::tests::media_roundtrip
    sync::media::tests::parallel_requests
    sync::media::tests::sanity_check

test result: FAILED. 286 passed; 18 failed; 0 ignored; 0 measured; 1 filtered out; finished in 2.35s

error: test failed, to rerun pass `-p anki --lib`</pre>
