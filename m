From: "Luk45135" <Luk45135@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: lime3ds
Date: Sat, 04 Jan 2025 21:40:22 +0000
Message-ID: <370978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370978
X-GitHub-Login: Luk45135
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build *lime3ds*

## Build log

Build Log
```
error: builder for '/nix/store/1j8szpfw87bwzjh5cw4rxxwa863dkb6c-lime3ds-2119.1.drv' failed with exit code 2;
       last 25 log lines:
       > [ 81%] Building CXX object src/core/CMakeFiles/lime_core.dir/arm/dynarmic/arm_dynarmic_cp15.cpp.o
       > [ 82%] Building CXX object src/core/CMakeFiles/lime_core.dir/arm/dynarmic/arm_exclusive_monitor.cpp.o
       > [ 82%] Building CXX object src/core/CMakeFiles/lime_core.dir/arm/dynarmic/arm_tick_counts.cpp.o
       > In file included from include/boost/asio.hpp:69,
       >                  from /build/source/src/core/rpc/udp_server.cpp:6:
       > include/boost/asio/co_composed.hpp:849:13: error: 'async_operation' has not been declared
       > include/boost/asio/co_composed.hpp:850:24: error: 'Op' has not been declared
       > include/boost/asio/co_composed.hpp: In member function 'auto boost::asio::detail::co_composed_promise<Executors, Handler, Return>::await_transform(int&&)':
       > include/boost/asio/co_composed.hpp:862:19: error: expected ')' before '&&' token
       > include/boost/asio/co_composed.hpp:862:16: note: to match this '('
       > include/boost/asio/co_composed.hpp:915:7: error: 'Op' does not name a type
       > include/boost/asio/co_composed.hpp:925:34: error: 'Op' was not declared in this scope; did you mean 'op'?
       > include/boost/asio/co_composed.hpp:925:21: error: expected primary-expression before '{' token
       > include/boost/asio/co_composed.hpp:925:21: error: expected ';' before '{' token
       > include/boost/asio/co_composed.hpp:925:34: error: 'Op' does not name a type
       > include/boost/asio/co_composed.hpp:925:36: error: expected '>' before '&&' token
       > include/boost/asio/co_composed.hpp:925:36: error: expected '(' before '&&' token
       > include/boost/asio/co_composed.hpp:925:38: error: expected identifier before '>' token
       > include/boost/asio/co_composed.hpp:931:7: error: expected ')' before '}' token
       > At global scope:
       > cc1plus: note: unrecognized command-line option '-Wno-unused-command-line-argument' may have been intended to silence earlier diagnostics
       > make[2]: *** [src/core/CMakeFiles/lime_core.dir/build.make:3338: src/core/CMakeFiles/lime_core.dir/rpc/udp_server.cpp.o] Error 1
       > make[2]: *** Waiting for unfinished jobs....
       > make[1]: *** [CMakeFiles/Makefile2:1324: src/core/CMakeFiles/lime_core.dir/all] Error 2
       > make: *** [Makefile:146: all] Error 2
```
## Additional context

## Metadata
```
❯ nix-shell -p nix-info --run "nix-info -m"     
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.69, NixOS, 25.05 (Warbler), 25.05.20250102.6df2492`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/apfqvr9kddcl6fscjvb92p4xdrqzcwk0-source`
```
## Notify maintainers

@arthsmn

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/370978
