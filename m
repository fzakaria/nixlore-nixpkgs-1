From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redis: 7.2.7 -> 8.0.2
Date: Mon, 30 Jun 2025 18:37:05 +0000
Message-ID: <403628.c3020309520@nixpkgs.nixlore.dev>
In-Reply-To: <403628@nixpkgs.nixlore.dev>
References: <403628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403628#issuecomment-3020309520
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 403628`
Commit: `46c725806a987375f8fe32cb9e1ab3f5f8dc5d1f`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- discourse
- discourseAllPlugins
- redis

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- discourse
- discourseAllPlugins
- redis

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- redis

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- redis

---

Error logs: `x86_64-darwin`

redis
<pre>    CC functions.o
    CC function_lua.o
    CC commands.o
    CC strl.o
    CC connection.o
    CC unix.o
    CC logreqres.o
    CC hnsw.o
    CC vset.o
    CC redis-cli.o
    CC redisassert.o
    CC cli_common.o
    CC cli_commands.o
    CC redis-benchmark.o
    LINK redis-server
clang: error: no such file or directory: '../deps/fast_float/libfast_float.a'
make[1]: *** [Makefile:421: redis-server] Error 1
make[1]: *** Waiting for unfinished jobs....
make[1]: Leaving directory '/private/tmp/nix-build-redis-8.0.2.drv-0/source/src'
make: *** [Makefile:11: all] Error 2</pre>

---

Error logs: `aarch64-darwin`

redis
<pre>    CC functions.o
    CC function_lua.o
    CC commands.o
    CC strl.o
    CC connection.o
    CC unix.o
    CC logreqres.o
    CC hnsw.o
    CC vset.o
    CC redis-cli.o
    CC redisassert.o
    CC cli_common.o
    CC cli_commands.o
    CC redis-benchmark.o
    LINK redis-server
clang: error: no such file or directory: '../deps/fast_float/libfast_float.a'
make[1]: *** [Makefile:421: redis-server] Error 1
make[1]: *** Waiting for unfinished jobs....
make[1]: Leaving directory '/private/tmp/nix-build-redis-8.0.2.drv-0/source/src'
make: *** [Makefile:11: all] Error 2</pre>
