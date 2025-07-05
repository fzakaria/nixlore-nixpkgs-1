From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clightning: add postgresql support
Date: Sat, 05 Jul 2025 18:07:14 +0000
Message-ID: <422151.c3039511855@nixpkgs.nixlore.dev>
In-Reply-To: <422151@nixpkgs.nixlore.dev>
References: <422151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422151#issuecomment-3039511855
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 422151`
Commit: `ef8ecbaf13626d2faec2119da98975bd312d60fe`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- clightning

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- clightning

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- clightning

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- clightning

---

Error logs: `x86_64-darwin`

clightning
<pre>Setting STATIC... 0
Setting CLANG_COVERAGE... 0
Setting ASAN... 0
Setting UBSAN... 0
Setting TEST_NETWORK... regtest
Setting HAVE_PYTHON3_MAKO... 1
Setting HAVE_LOWDOWN... 1
Setting SHA256SUM... sha256sum
Setting FUZZING... 0
Setting RUST... 0
Setting PYTHON... python3
configurePhase completed in 1 minutes 12 seconds
Running phase: buildPhase
@nix {"action":"setPhase","phase":"buildPhase"}
build flags: -j2 SHELL=/nix/store/bzk59iv9qh7p5zi6r3j4cdgws61ggwij-bash-5.2p37/bin/bash VERSION=v25.05
CC: clang -DCLN_NEXT_VERSION="v25.05" -DPKGLIBEXECDIR="/nix/store/k2p5glrvi0lgfpi441p1kvw26rwzij0l-clightning-25.05/libexec/c-lightning" -DBINDIR="/nix/store/k2p5glrvi0lgfpi441p1kvw26rwzij0l-clightning-25.05/bin" -DPLUGINDIR="/nix/store/k2p5glrvi0lgfpi441p1kvw26rwzij0l-clightning-25.05/libexec/c-lightning/plugins" -DCCAN_TAL_NEVER_RETURN_NULL=1 -Wall -Wundef -Wmissing-prototypes -Wmissing-declarations -Wstrict-prototypes -Wold-style-definition -Werror -std=gnu11 -g -fstack-protector-strong -Og -I ccan -I external/libwally-core/include/ -I external/libwally-core/src/secp256k1/include/ -I external/jsmn/ -I external/libbacktrace/ -I external/gheap/ -I external/build-x86_64-apple-darwin/libbacktrace-build -I . -I/usr/local/include   -I/nix/store/1k7y2z84w8gw72dbbj3rl07zq84kcw2g-libpq-17.5-dev/include    -DSHACHAIN_BITS=48 -DJSMN_PARENT_LINKS  -DCOMPAT_V052=1 -DCOMPAT_V060=1 -DCOMPAT_V061=1 -DCOMPAT_V062=1 -DCOMPAT_V070=1 -DCOMPAT_V072=1 -DCOMPAT_V073=1 -DCOMPAT_V080=1 -DCOMPAT_V081=1 -DCOMPAT_V082=1 -DCOMPAT_V090=1 -DCOMPAT_V0100=1 -DCOMPAT_V0121=1  -c -o
/nix/store/bzk59iv9qh7p5zi6r3j4cdgws61ggwij-bash-5.2p37/bin/bash: tools/fromschema.py: /usr/bin/env: bad interpreter: Operation not permitted
make: *** [doc/Makefile:202: doc/addgossip.7.md] Error 126
make: *** Waiting for unfinished jobs....
LD: clang   -Og  config.vars  -Lexternal/build-x86_64-apple-darwin -lwallycore -lsecp256k1 -ljsmn -lbacktrace -L/usr/local/include -lm -lsqlite3  -L/nix/store/hgisjf54cxi1fyznrad1ffgmfv66bp75-libpq-17.5/lib -lpq -lsodium -lz -o</pre>

---

Error logs: `aarch64-darwin`

clightning
<pre>Setting PYTEST... python3 -m pytest
Setting STATIC... 0
Setting CLANG_COVERAGE... 0
Setting ASAN... 0
Setting UBSAN... 0
Setting TEST_NETWORK... regtest
Setting HAVE_PYTHON3_MAKO... 1
Setting HAVE_LOWDOWN... 1
Setting SHA256SUM... sha256sum
Setting FUZZING... 0
Setting RUST... 0
Setting PYTHON... python3
Running phase: buildPhase
@nix {"action":"setPhase","phase":"buildPhase"}
build flags: -j2 SHELL=/nix/store/nravshvfviv75plf26nwfwzg8ldl3z8s-bash-5.2p37/bin/bash VERSION=v25.05
CC: clang -I/opt/homebrew/opt/sqlite/include -DCLN_NEXT_VERSION="v25.05" -DPKGLIBEXECDIR="/nix/store/r5hnr95yby7yl784ilhsiklyi4406437-clightning-25.05/libexec/c-lightning" -DBINDIR="/nix/store/r5hnr95yby7yl784ilhsiklyi4406437-clightning-25.05/bin" -DPLUGINDIR="/nix/store/r5hnr95yby7yl784ilhsiklyi4406437-clightning-25.05/libexec/c-lightning/plugins" -DCCAN_TAL_NEVER_RETURN_NULL=1 -Wall -Wundef -Wmissing-prototypes -Wmissing-declarations -Wstrict-prototypes -Wold-style-definition -Werror -std=gnu11 -g -fstack-protector-strong -Og -I ccan -I external/libwally-core/include/ -I external/libwally-core/src/secp256k1/include/ -I external/jsmn/ -I external/libbacktrace/ -I external/gheap/ -I external/build-arm64-apple-darwin/libbacktrace-build -I . -I/opt/homebrew/include   -I/nix/store/b2r43zsw61gjmpm0f9122ikvwhnhjahb-libpq-17.5-dev/include    -DSHACHAIN_BITS=48 -DJSMN_PARENT_LINKS  -DCOMPAT_V052=1 -DCOMPAT_V060=1 -DCOMPAT_V061=1 -DCOMPAT_V062=1 -DCOMPAT_V070=1 -DCOMPAT_V072=1 -DCOMPAT_V073=1 -DCOMPAT_V080=1 -DCOMPAT_V081=1 -DCOMPAT_V082=1 -DCOMPAT_V090=1 -DCOMPAT_V0100=1 -DCOMPAT_V0121=1  -c -o
/nix/store/nravshvfviv75plf26nwfwzg8ldl3z8s-bash-5.2p37/bin/bash: tools/fromschema.py: /usr/bin/env: bad interpreter: Operation not permitted
make: *** [doc/Makefile:202: doc/addgossip.7.md] Error 126
make: *** Waiting for unfinished jobs....
LD: clang -L/opt/homebrew/opt/sqlite/lib   -Og  config.vars  -Lexternal/build-arm64-apple-darwin -lwallycore -lsecp256k1 -ljsmn -lbacktrace -L/opt/homebrew/include -lm -lsqlite3  -L/nix/store/6xvkx00ghwhzrw90hbg36nv5phwp07ql-libpq-17.5/lib -lpq -lsodium -lz -o</pre>

---

darwin failures are sandbox related, will hopefully build fine in hydra.
