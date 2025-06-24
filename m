From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [25.05] lixPackageSets.*: fix for CVE-2025-46415 and CVE-2025-46416
Date: Tue, 24 Jun 2025 15:40:23 +0000
Message-ID: <419583.c3001003427@nixpkgs.nixlore.dev>
In-Reply-To: <419583@nixpkgs.nixlore.dev>
References: <419583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419583#issuecomment-3001003427
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 419583`
Commit: `b18f547147b166f6461430b6d8e34d5ddd8d803c`

---
### `x86_64-linux`

  :x: 13 packages failed to build:

- lixPackageSets.git.colmena
- lixPackageSets.git.lix
- lixPackageSets.git.lix.debug
- lixPackageSets.git.lix.dev
- lixPackageSets.git.lix.devdoc
- lixPackageSets.git.lix.doc
- lixPackageSets.git.lix.man
- lixPackageSets.git.nix-direnv
- lixPackageSets.git.nix-eval-jobs
- lixPackageSets.git.nix-fast-build
- lixPackageSets.git.nix-fast-build.dist
- lixStatic
- lixStatic.dev

  :white_check_mark: 33 packages built:

- lix (lixPackageSets.lix_2_91.lix, lixPackageSets.stable.lix)
- lix.debug (lixPackageSets.lix_2_91.lix.debug, lixPackageSets.stable.lix.debug)
- lix.dev (lixPackageSets.lix_2_91.lix.dev, lixPackageSets.stable.lix.dev)
- lix.devdoc (lixPackageSets.lix_2_91.lix.devdoc, lixPackageSets.stable.lix.devdoc)
- lix.doc (lixPackageSets.lix_2_91.lix.doc, lixPackageSets.stable.lix.doc)
- lix.man (lixPackageSets.lix_2_91.lix.man, lixPackageSets.stable.lix.man)
- lixPackageSets.latest.colmena (lixPackageSets.lix_2_93.colmena)
- lixPackageSets.latest.lix (lixPackageSets.lix_2_93.lix)
- lixPackageSets.latest.lix.debug (lixPackageSets.lix_2_93.lix.debug)
- lixPackageSets.latest.lix.dev (lixPackageSets.lix_2_93.lix.dev)
- lixPackageSets.latest.lix.devdoc (lixPackageSets.lix_2_93.lix.devdoc)
- lixPackageSets.latest.lix.doc (lixPackageSets.lix_2_93.lix.doc)
- lixPackageSets.latest.lix.man (lixPackageSets.lix_2_93.lix.man)
- lixPackageSets.latest.nix-direnv (lixPackageSets.lix_2_93.nix-direnv)
- lixPackageSets.latest.nix-eval-jobs (lixPackageSets.lix_2_93.nix-eval-jobs)
- lixPackageSets.latest.nix-fast-build (lixPackageSets.lix_2_93.nix-fast-build)
- lixPackageSets.latest.nix-fast-build.dist (lixPackageSets.lix_2_93.nix-fast-build.dist)
- lixPackageSets.stable.colmena (lixPackageSets.lix_2_91.colmena)
- lixPackageSets.stable.nix-direnv (lixPackageSets.lix_2_91.nix-direnv)
- lixPackageSets.stable.nix-eval-jobs (lixPackageSets.lix_2_91.nix-eval-jobs)
- lixPackageSets.stable.nix-fast-build (lixPackageSets.lix_2_91.nix-fast-build)
- lixPackageSets.stable.nix-fast-build.dist (lixPackageSets.lix_2_91.nix-fast-build.dist)
- lixPackageSets.lix_2_92.colmena
- lixPackageSets.lix_2_92.lix
- lixPackageSets.lix_2_92.lix.debug
- lixPackageSets.lix_2_92.lix.dev
- lixPackageSets.lix_2_92.lix.devdoc
- lixPackageSets.lix_2_92.lix.doc
- lixPackageSets.lix_2_92.lix.man
- lixPackageSets.lix_2_92.nix-direnv
- lixPackageSets.lix_2_92.nix-eval-jobs
- lixPackageSets.lix_2_92.nix-fast-build
- lixPackageSets.lix_2_92.nix-fast-build.dist

---

Error logs: `x86_64-linux`

lixPackageSets.git.lix
<pre>SKIPPED [1] ../tests/functional2/store/test_evil_nars.py:139: filesystem does not use unicode normalization
======== 25 failed, 110 passed, 4 skipped, 3 xfailed, 1 error in 4.97s =========

141/143 lix:installcheck / functional-binary-cache-build-remote                     OK              12.18s
142/143 lix:installcheck / functional-flakes-mercurial                              OK              25.82s
143/143 lix:installcheck / functional-fetchMercurial                                OK              29.71s

Summary of Failures:

140/143 lix:installcheck / functional2                                     FAIL             5.74s   exit status 1

Ok:                 139
Expected Fail:      0
Fail:               1
Unexpected Pass:    0
Skipped:            3
Timeout:            0

Full log written to /build/source/build/meson-logs/testlog.txt</pre>

lixStatic
<pre>(.text+0x314c): undefined reference to `tgetent'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: (.text+0x3203): undefined reference to `tgetstr'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: (.text+0x322a): undefined reference to `tgetnum'
/nix/store/6ial8cx639pxckp3kkl324iycqaarnzh-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: (.text+0x323c): undefined reference to `tgetnum'
collect2: error: ld returned 1 exit status
[324/325] x86_64-unknown-linux-musl-g++ -Itests/unit/liblixexpr-tests.p -Itests/unit -I../tests/unit -I../tests/unit/libexpr-support -I../tests/unit/libstore-support -Isrc/libstore -I../src/libstore -Isrc/libutil -I../src/libutil -Isrc/libexpr -I../src/libexpr -Isrc/libfetchers -I../src/libfetchers -fdiagnostics-color=always -fpch-preprocess -include precompiled-headers.hh -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -std=c++2a -O2 -g -include config.h -Wno-deprecated-declarations -Wimplicit-fallthrough -Werror=switch -Werror=switch-enum -Werror=unused-result -Wdeprecated-copy -Wignored-qualifiers -Werror=suggest-override -D_GLIBCXX_ASSERTIONS=1 -fsanitize=signed-integer-overflow -fsanitize-undefined-trap-on-error -ffile-prefix-map=../src=src -DGTEST_HAS_PTHREAD=1 -MD -MQ tests/unit/liblixexpr-tests.p/libexpr_error_traces.cc.o -MF tests/unit/liblixexpr-tests.p/libexpr_error_traces.cc.o.d -o tests/unit/liblixexpr-tests.p/libexpr_error_traces.cc.o -c ../tests/unit/libexpr/error_traces.cc
In file included from ../src/libutil/types.hh:4,
                 from ../src/libexpr/symbol-table.hh:8,
                 from ../src/libexpr/value.hh:11,
                 from ../tests/unit/libexpr-support/tests/libexpr.hh:7,
                 from ../tests/unit/libexpr/error_traces.cc:4:
../src/libutil/ref.hh:28:20: warning: template-id not allowed for constructor in C++20 [-Wtemplate-id-cdtor]
   28 |     explicit ref<T>(const std::shared_ptr<T> & p)
      |                    ^
../src/libutil/ref.hh:28:20: note: remove the '< >'
../src/libutil/ref.hh:35:21: warning: template-id not allowed for constructor in C++20 [-Wtemplate-id-cdtor]
   35 |     explicit ref<T>(T * p)
      |                     ^
../src/libutil/ref.hh:35:21: note: remove the '< >'
ninja: build stopped: subcommand failed.</pre>
