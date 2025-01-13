From: "massix" <massix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: lldb_14
Date: Mon, 13 Jan 2025 09:48:05 +0000
Message-ID: <373400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373400
X-GitHub-Login: massix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps to reproduce

Steps to reproduce the behavior:

1. `nix shell github:nixos/nixpkgs/nixos-unstable#lldb_14`

## Build log

Build Log
```
error: builder for '/nix/store/7plaf8ff24b0a5xlnm2cxri94b23f4rm-lldb-14.0.6.drv' failed with exit code 1;
       last 25 log lines:
       > In file included from /nix/store/0nhi47d5ip48wprxnava6vv973zzzndf-libcxx-19.1.5-dev/include/c++/v1/__format/formatter_integral.h:21:
       > In file included from /nix/store/0nhi47d5ip48wprxnava6vv973zzzndf-libcxx-19.1.5-dev/include/c++/v1/__format/formatter_output.h:22:
       > In file included from /nix/store/0nhi47d5ip48wprxnava6vv973zzzndf-libcxx-19.1.5-dev/include/c++/v1/__format/parser_std_format_spec.h:39:
       > /nix/store/0nhi47d5ip48wprxnava6vv973zzzndf-libcxx-19.1.5-dev/include/c++/v1/string:2392:3: error: implicit instantiation of undefined template 'std::char_traits<unsigned 
char>'
       >  2392 |   traits_type::assign(__p[__n], value_type());
       >       |   ^
       > /nix/store/0nhi47d5ip48wprxnava6vv973zzzndf-libcxx-19.1.5-dev/include/c++/v1/__fwd/string.h:23:29: note: template is declared here
       >    23 | struct _LIBCPP_TEMPLATE_VIS char_traits;
       >       |                             ^
       > 4 errors generated.
       > [662/965] Building CXX object source/Plugins/Process/gdb-remote/CMakeFiles/lldbPluginProcessGDBRemote.dir/GDBRemoteRegisterContext.cpp.o
       > [663/965] Building CXX object source/Plugins/Process/gdb-remote/CMakeFiles/lldbPluginProcessGDBRemote.dir/GDBRemoteCommunicationServerPlatform.cpp.o
       > [664/965] Building LLDB Lua wrapper
       > [665/965] Building CXX object source/Plugins/Process/gdb-remote/CMakeFiles/lldbPluginProcessGDBRemote.dir/ProcessGDBRemoteLog.cpp.o
       > [666/965] Building CXX object source/Initialization/CMakeFiles/lldbInitialization.dir/SystemInitializer.cpp.o
       > [667/965] Building CXX object source/Initialization/CMakeFiles/lldbInitialization.dir/SystemInitializerCommon.cpp.o
       > [668/965] Building CXX object source/Plugins/Process/gdb-remote/CMakeFiles/lldbPluginProcessGDBRemote.dir/GDBRemoteCommunicationClient.cpp.o
       > [669/965] Building CXX object source/Plugins/Process/gdb-remote/CMakeFiles/lldbPluginProcessGDBRemote.dir/ThreadGDBRemote.cpp.o
       > [670/965] Building CXX object source/Initialization/CMakeFiles/lldbInitialization.dir/SystemLifetimeManager.cpp.o
       > [671/965] Building CXX object source/Plugins/TraceExporter/common/CMakeFiles/lldbPluginTraceExporterCommon.dir/TraceHTR.cpp.o
       > [672/965] Building CXX object source/Plugins/ABI/AArch64/CMakeFiles/lldbPluginABIAArch64.dir/ABIAArch64.cpp.o
       > [673/965] Building LLDB Python wrapper
       > Deprecated command line option: -py3. Ignored, this option is no longer supported.
       > [674/965] Building CXX object source/Plugins/Process/gdb-remote/CMakeFiles/lldbPluginProcessGDBRemote.dir/ProcessGDBRemote.cpp.o
       > ninja: build stopped: subcommand failed.
       For full logs, run 'nix log /nix/store/7plaf8ff24b0a5xlnm2cxri94b23f4rm-lldb-14.0.6.drv'.

```
## Additional context

This is on a `aarch64-darwin` (Apple Silicon M4 Pro).

## Metadata
```
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.1.0, macOS 15.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.25.3`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

```
## Notify maintainers

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/373400
