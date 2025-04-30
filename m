From: "alto4truth" <alto4truth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mitmproxy: cannot find mitmproxy-linux-redirector binary, /nix/store/fqm9bqqlmaqqr02qbalm1bazp810qfiw-python3-3.12.9/bin/mitmproxy-linux-redirector does not exist
Date: Wed, 30 Apr 2025 11:39:16 +0000
Message-ID: <403028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403028
X-GitHub-Login: alto4truth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Mitmproxy cannot find mitmproxy-linux-redirector. This does happen in `local` mode and does not in `regular` (I haven't tested other modes)

### Steps to reproduce

1. `nix-shell -p mitmproxy` using nixos/nixpkgs unstable channel
2. `mitmproxy --mode local`

### Expected behaviour

mitmproxy successfully opens the TUI and continues to work

### Screenshots

_No response_

### Relevant log output
```console
mitmproxy --mode local
ERROR:mitmproxy.addons.proxyserver:/nix/store/fqm9bqqlmaqqr02qbalm1bazp810qfiw-python3-3.12.9/bin/mitmproxy-linux-redirector does not exist

Stack backtrace:
   0: <unknown>
   1: <unknown>
   2: <unknown>
   3: <unknown>
   4: cfunction_vectorcall_FASTCALL_KEYWORDS
   5: _PyEval_EvalFrameDefault
   6: PyGen_am_send
   7: task_step_impl
   8: _asyncio_Task___init__
   9: type_call
  10: _PyObject_MakeTpCall
  11: _PyEval_EvalFrameDefault
  12: PyGen_am_send
  13: task_step_impl
  14: _asyncio_Task___init__
  15: type_call
  16: _PyObject_MakeTpCall
  17: _PyEval_EvalFrameDefault
  18: PyGen_am_send
  19: task_step_impl
  20: task_step
  21: _PyObject_MakeTpCall
  22: context_run
  23: cfunction_vectorcall_FASTCALL_KEYWORDS
  24: _PyEval_EvalFrameDefault
  25: PyEval_EvalCode.localalias
  26: run_eval_code_obj
  27: run_mod
  28: _PyRun_SimpleFileObject
  29: _PyRun_AnyFileObject.localalias
  30: Py_RunMain.localalias
  31: __libc_start_call_main
  32: __libc_start_main_impl
  33: _start
Error logged during startup:
/nix/store/fqm9bqqlmaqqr02qbalm1bazp810qfiw-python3-3.12.9/bin/mitmproxy-linux-redirector does not exist

Stack backtrace:
   0: <unknown>
   1: <unknown>
   2: <unknown>
   3: <unknown>
   4: cfunction_vectorcall_FASTCALL_KEYWORDS
   5: _PyEval_EvalFrameDefault
   6: PyGen_am_send
   7: task_step_impl
   8: _asyncio_Task___init__
   9: type_call
  10: _PyObject_MakeTpCall
  11: _PyEval_EvalFrameDefault
  12: PyGen_am_send
  13: task_step_impl
  14: _asyncio_Task___init__
  15: type_call
  16: _PyObject_MakeTpCall
  17: _PyEval_EvalFrameDefault
  18: PyGen_am_send
  19: task_step_impl
  20: task_step
  21: _PyObject_MakeTpCall
  22: context_run
  23: cfunction_vectorcall_FASTCALL_KEYWORDS
  24: _PyEval_EvalFrameDefault
  25: PyEval_EvalCode.localalias
  26: run_eval_code_obj
  27: run_mod
  28: _PyRun_SimpleFileObject
  29: _PyRun_AnyFileObject.localalias
  30: Py_RunMain.localalias
  31: __libc_start_call_main
  32: __libc_start_main_impl
  33: _start
```
### Additional context

_No response_

### System metadata

nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.24, NixOS, 25.05 (Warbler), 25.05pre789333.f771eb401a46`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/3rzxgcszf8f7gsiwm96ayk1wc795xlab-nixos/nixos`

### Notify maintainers

@SuperSandro2000

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/403028
