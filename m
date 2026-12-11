From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headroom: 0.44.0 -> 0.46.0
Date: Fri, 11 Dec 2026 16:41:10 +0000
Message-ID: <600301.c7627533334@nixpkgs.nixlore.dev>
In-Reply-To: <600301@nixpkgs.nixlore.dev>
References: <600301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600301#issuecomment-7627533334
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 600301`
Commit: `1a190844575f471a148b700ed80820f4011cc12e`

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- headroom

---

headroom
<pre>tests/test_proxy_loopback_gating.py::test_debug_memory_is_available_to_loopback_published_container_host
tests/test_upstream_guard.py::test_no_route_forwards_to_a_loopback_upstream
  /nix/store/kvkipv4jhb28882jb9mlh8mp9bhg16ig-python3.14-fastapi-0.141.1/lib/python3.14/site-packages/fastapi/openapi/utils.py:303: UserWarning: Duplicate Operation ID backend_api_codex_responses_subpath_backend_api_codex_responses__sub_path__get for function backend_api_codex_responses_subpath at /nix/var/nix/builds/nix-30253-1419276500/source/headroom/providers/proxy_routes.py
    warnings.warn(message, stacklevel=1)

tests/test_proxy_loopback_gating.py::test_debug_memory_is_available_to_loopback_published_container_host
tests/test_upstream_guard.py::test_no_route_forwards_to_a_loopback_upstream
  /nix/store/kvkipv4jhb28882jb9mlh8mp9bhg16ig-python3.14-fastapi-0.141.1/lib/python3.14/site-packages/fastapi/openapi/utils.py:303: UserWarning: Duplicate Operation ID passthrough__path__get for function passthrough at /nix/var/nix/builds/nix-30253-1419276500/source/headroom/providers/proxy_routes.py
    warnings.warn(message, stacklevel=1)

tests/test_storage/test_sqlite_legacy_offsets.py::test_rollback_uri_keeps_windows_unc_authority_in_the_path
tests/test_storage/test_sqlite_legacy_offsets.py::test_rollback_uri_keeps_windows_unc_authority_in_the_path
  /nix/var/nix/builds/nix-30253-1419276500/source/headroom/storage/sqlite_rollback.py:11: DeprecationWarning: pathlib.PurePath.as_uri() is deprecated and scheduled for removal in Python 3.19. Use pathlib.Path.as_uri().
    uri = path.as_uri()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_install/test_runtime.py::test_process_is_exiting_detects_a_real_zombie - assert False is True
= 1 failed, 21136 passed, 423 skipped, 273 deselected, 10163 warnings, 12 subtests passed in 2583.11s (0:43:03) =
&lt;sys&gt;:0: DeprecationWarning: builtin type swigvarlink has no __module__ attribute</pre>
