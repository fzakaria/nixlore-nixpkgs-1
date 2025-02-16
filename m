From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.libbs: init at 2.8.0
Date: Sun, 16 Feb 2025 21:58:21 +0000
Message-ID: <369305.c2661636667@nixpkgs.nixlore.dev>
In-Reply-To: <369305@nixpkgs.nixlore.dev>
References: <369305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369305#issuecomment-2661636667
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
> FAILED jfx_bridge/test_bridge.py::TestBridge::test_remote_eval - TimeoutError: timed out
       > FAILED jfx_bridge/test_bridge.py::TestBridge::test_remote_eval_bad_code - TimeoutError: timed out
       > FAILED jfx_bridge/test_bridge.py::TestBridge::test_remote_eval_kwargs - TimeoutError: timed out
       > FAILED jfx_bridge/test_bridge.py::TestBridge::test_remote_eval_timeout - TimeoutError: timed out
       > FAILED jfx_bridge/test_bridge.py::TestBridge::test_remote_inheritance - TimeoutError: timed out
       > FAILED jfx_bridge/test_bridge.py::TestBridge::test_remote_iterable - TimeoutError: timed out
       > FAILED jfx_bridge/test_bridge.py::TestBridge::test_remote_iterable_for - TimeoutError: timed out
       > FAILED jfx_bridge/test_bridge.py::TestBridge::test_remoteify_class - TimeoutError: timed out
       > FAILED jfx_bridge/test_bridge.py::TestBridge::test_remoteify_class_with_inheritance - TimeoutError: timed out
       > FAILED jfx_bridge/test_bridge.py::TestBridge::test_remoteify_function_with_args - TimeoutError: timed out
       > FAILED jfx_bridge/test_bridge.py::TestBridge::test_remoteify_function_with_imports - TimeoutError: timed out
       > FAILED jfx_bridge/test_bridge.py::TestBridge::test_remoteify_function_with_kwargs - TimeoutError: timed out
       > FAILED jfx_bridge/test_bridge.py::TestBridge::test_remoteify_module - TimeoutError: timed out
       > FAILED jfx_bridge/test_bridge.py::TestBridge::test_remoteify_same_names - TimeoutError: timed out
       > FAILED jfx_bridge/test_bridge.py::TestBridge::test_remoteify_simple_function - TimeoutError: timed out
       > FAILED jfx_bridge/test_bridge.py::TestBridge::test_remoteify_unindented - TimeoutError: timed out
       > FAILED jfx_bridge/test_bridge.py::TestBridge::test_serialize_deserialize_bytes - TimeoutError: timed out
       > FAILED jfx_bridge/test_bridge.py::TestBridge::test_serialize_deserialize_types - TimeoutError: timed out
       > FAILED jfx_bridge/test_bridge.py::TestBridge::test_set - TimeoutError: timed out
       > FAILED jfx_bridge/test_bridge.py::TestBridge::test_slicing - TimeoutError: timed out
       > FAILED jfx_bridge/test_bridge.py::TestBridge::test_truediv - TimeoutError: timed out
       > FAILED jfx_bridge/test_bridge.py::TestBridge::test_unhashable - TimeoutError: timed out
       > FAILED jfx_bridge/test_bridge.py::TestBridge::test_unicode_strings_only_when_required - TimeoutError: timed out
       > FAILED jfx_bridge/test_bridge.py::TestBridgeZZZZZZZShutdown::test_zzzzzz_shutdown - PermissionError: [Errno 1] Operation not permitted
       > =========== 48 failed, 3 skipped, 10 deselected in 465.24s (0:07:45) ===========
       For full logs, run 'nix log /nix/store/6misscxz5j0faqfvix6wxmfrgz835vwg-python3.12-jfx-bridge-1.0.0.drv'.
error: 1 dependencies of derivation '/nix/store/2vngclx3ylvd5wg91vy5l19dnx1m10qb-python3.12-ghidra-bridge-1.0.0.drv' failed to build
error: 2 dependencies of derivation '/nix/store/zvyp61yicrz2gv297dxcbf9j0ypc97wl-python3.12-libbs-2.8.0.drv' failed to build
error: builder for '/nix/store/8rn37q0lfymvqz7sg46syjgmdqpm3j19-python3.13-jfx-bridge-1.0.0.drv' failed with exit code 1;
       last 25 log lines:
       > FAILED jfx_bridge/test_bridge.py::TestBridge::test_remote_eval - TimeoutError: timed out
       > FAILED jfx_bridge/test_bridge.py::TestBridge::test_remote_eval_bad_code - TimeoutError: timed out
       > FAILED jfx_bridge/test_bridge.py::TestBridge::test_remote_eval_kwargs - TimeoutError: timed out
       > FAILED jfx_bridge/test_bridge.py::TestBridge::test_remote_eval_timeout - TimeoutError: timed out
       > FAILED jfx_bridge/test_bridge.py::TestBridge::test_remote_inheritance - TimeoutError: timed out
       > FAILED jfx_bridge/test_bridge.py::TestBridge::test_remote_iterable - TimeoutError: timed out
       > FAILED jfx_bridge/test_bridge.py::TestBridge::test_remote_iterable_for - TimeoutError: timed out
       > FAILED jfx_bridge/test_bridge.py::TestBridge::test_remoteify_class - TimeoutError: timed out
       > FAILED jfx_bridge/test_bridge.py::TestBridge::test_remoteify_class_with_inheritance - TimeoutError: timed out
       > FAILED jfx_bridge/test_bridge.py::TestBridge::test_remoteify_function_with_args - TimeoutError: timed out
       > FAILED jfx_bridge/test_bridge.py::TestBridge::test_remoteify_function_with_imports - TimeoutError: timed out
       > FAILED jfx_bridge/test_bridge.py::TestBridge::test_remoteify_function_with_kwargs - TimeoutError: timed out
       > FAILED jfx_bridge/test_bridge.py::TestBridge::test_remoteify_module - TimeoutError: timed out
       > FAILED jfx_bridge/test_bridge.py::TestBridge::test_remoteify_same_names - TimeoutError: timed out
       > FAILED jfx_bridge/test_bridge.py::TestBridge::test_remoteify_simple_function - TimeoutError: timed out
       > FAILED jfx_bridge/test_bridge.py::TestBridge::test_remoteify_unindented - TimeoutError: timed out
       > FAILED jfx_bridge/test_bridge.py::TestBridge::test_serialize_deserialize_bytes - TimeoutError: timed out
       > FAILED jfx_bridge/test_bridge.py::TestBridge::test_serialize_deserialize_types - TimeoutError: timed out
       > FAILED jfx_bridge/test_bridge.py::TestBridge::test_set - TimeoutError: timed out
       > FAILED jfx_bridge/test_bridge.py::TestBridge::test_slicing - TimeoutError: timed out
       > FAILED jfx_bridge/test_bridge.py::TestBridge::test_truediv - TimeoutError: timed out
       > FAILED jfx_bridge/test_bridge.py::TestBridge::test_unhashable - TimeoutError: timed out
       > FAILED jfx_bridge/test_bridge.py::TestBridge::test_unicode_strings_only_when_required - TimeoutError: timed out
       > FAILED jfx_bridge/test_bridge.py::TestBridgeZZZZZZZShutdown::test_zzzzzz_shutdown - PermissionError: [Errno 1] Operation not permitted
```
