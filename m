From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] capnproto: 1.1.0 -> 1.2.0
Date: Sun, 13 Jul 2025 16:25:08 +0000
Message-ID: <417114.r3014235863@nixpkgs.nixlore.dev>
In-Reply-To: <417114@nixpkgs.nixlore.dev>
References: <417114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417114#pullrequestreview-3014235863
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 417114`
Commit: `563ad3e49f9dd93f482c71cb9f1f4a16405f480d`

---
### `aarch64-linux`

  :fast_forward: 11 packages marked as broken and skipped:

- lixPackageSets.lix_2_90.colmena
- lixPackageSets.lix_2_90.lix
- lixPackageSets.lix_2_90.lix.debug
- lixPackageSets.lix_2_90.lix.dev
- lixPackageSets.lix_2_90.lix.devdoc
- lixPackageSets.lix_2_90.lix.doc
- lixPackageSets.lix_2_90.lix.man
- lixPackageSets.lix_2_90.nix-direnv
- lixPackageSets.lix_2_90.nix-eval-jobs
- lixPackageSets.lix_2_90.nix-fast-build
- lixPackageSets.lix_2_90.nix-fast-build.dist

  :x: 2 packages failed to build:

- lixStatic
- lixStatic.dev

  :white_check_mark: 83 packages built:

- brise
- capnproto
- capnproto-java
- capnproto-rust
- capnproto.debug
- cargo-rr
- conmon-rs
- fcitx5-rime
- flowgger
- g3proxy
- gitbutler
- ibus-engines.rime
- laminar
- laminar.doc
- librime
- lix (lixPackageSets.lix_2_91.lix, lixPackageSets.stable.lix)
- lix.debug (lixPackageSets.lix_2_91.lix.debug, lixPackageSets.stable.lix.debug)
- lix.dev (lixPackageSets.lix_2_91.lix.dev, lixPackageSets.stable.lix.dev)
- lix.devdoc (lixPackageSets.lix_2_91.lix.devdoc, lixPackageSets.stable.lix.devdoc)
- lix.doc (lixPackageSets.lix_2_91.lix.doc, lixPackageSets.stable.lix.doc)
- lix.man (lixPackageSets.lix_2_91.lix.man, lixPackageSets.stable.lix.man)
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
- naja
- naja.dev
- naja.lib
- notify-client
- perses
- perses.cue
- python312Packages.pycapnp
- python312Packages.pycapnp.dist
- rime-data
- rime-ls
- rime-wanxiang
- rr
- sequoia-sq
- sh4d0wup
- sonic-lineup
- sonic-visualiser
- surelog
- turbo
- turbo-unwrapped
- uhdm
- veilid
- veilid.dev
- veilid.lib
- yosys-synlig

---
### `aarch64-darwin`

  :fast_forward: 10 packages marked as broken and skipped:

- lixPackageSets.lix_2_90.colmena
- lixPackageSets.lix_2_90.lix
- lixPackageSets.lix_2_90.lix.dev
- lixPackageSets.lix_2_90.lix.devdoc
- lixPackageSets.lix_2_90.lix.doc
- lixPackageSets.lix_2_90.lix.man
- lixPackageSets.lix_2_90.nix-direnv
- lixPackageSets.lix_2_90.nix-eval-jobs
- lixPackageSets.lix_2_90.nix-fast-build
- lixPackageSets.lix_2_90.nix-fast-build.dist

  :x: 4 packages failed to build:

- lixStatic
- lixStatic.dev
- sequoia-sq
- sh4d0wup

  :white_check_mark: 66 packages built:

- capnproto
- capnproto-java
- capnproto-rust
- flowgger
- g3proxy
- gitbutler
- librime
- lix (lixPackageSets.lix_2_91.lix, lixPackageSets.stable.lix)
- lix.dev (lixPackageSets.lix_2_91.lix.dev, lixPackageSets.stable.lix.dev)
- lix.devdoc (lixPackageSets.lix_2_91.lix.devdoc, lixPackageSets.stable.lix.devdoc)
- lix.doc (lixPackageSets.lix_2_91.lix.doc, lixPackageSets.stable.lix.doc)
- lix.man (lixPackageSets.lix_2_91.lix.man, lixPackageSets.stable.lix.man)
- lixPackageSets.git.colmena
- lixPackageSets.git.lix
- lixPackageSets.git.lix.dev
- lixPackageSets.git.lix.devdoc
- lixPackageSets.git.lix.doc
- lixPackageSets.git.lix.man
- lixPackageSets.git.nix-direnv
- lixPackageSets.git.nix-eval-jobs
- lixPackageSets.git.nix-fast-build
- lixPackageSets.git.nix-fast-build.dist
- lixPackageSets.latest.colmena (lixPackageSets.lix_2_93.colmena)
- lixPackageSets.latest.lix (lixPackageSets.lix_2_93.lix)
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
- lixPackageSets.lix_2_92.lix.dev
- lixPackageSets.lix_2_92.lix.devdoc
- lixPackageSets.lix_2_92.lix.doc
- lixPackageSets.lix_2_92.lix.man
- lixPackageSets.lix_2_92.nix-direnv
- lixPackageSets.lix_2_92.nix-eval-jobs
- lixPackageSets.lix_2_92.nix-fast-build
- lixPackageSets.lix_2_92.nix-fast-build.dist
- modrinth-app
- modrinth-app-unwrapped
- naja
- naja.dev
- naja.lib
- perses
- perses.cue
- python312Packages.pycapnp
- python312Packages.pycapnp.dist
- rime-data
- rime-wanxiang
- surelog
- turbo
- turbo-unwrapped
- uhdm
- veilid
- veilid.dev
- veilid.lib
- yosys-synlig

---

Error logs: `aarch64-linux`

lixStatic
<pre>../src/libutil/ref.hh:28:20: note: remove the '< >'
../src/libutil/ref.hh:35:21: warning: template-id not allowed for constructor in C++20 [-Wtemplate-id-cdtor]
   35 |     explicit ref<T>(T * p)
      |                     ^
../src/libutil/ref.hh:35:21: note: remove the '< >'
[321/325] aarch64-unknown-linux-musl-g++ -Itests/unit/liblixexpr-tests.p -Itests/unit -I../tests/unit -I../tests/unit/libexpr-support -I../tests/unit/libstore-support -Isrc/libstore -I../src/libstore -Isrc/libutil -I../src/libutil -Isrc/libexpr -I../src/libexpr -Isrc/libfetchers -I../src/libfetchers -fdiagnostics-color=always -fpch-preprocess -include precompiled-headers.hh -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -std=c++2a -O2 -g -include config.h -Wno-deprecated-declarations -Wimplicit-fallthrough -Werror=switch -Werror=switch-enum -Werror=unused-result -Wdeprecated-copy -Wignored-qualifiers -Werror=suggest-override -D_GLIBCXX_ASSERTIONS=1 -fsanitize=signed-integer-overflow -fsanitize-undefined-trap-on-error -ffile-prefix-map=../src=src -DGTEST_HAS_PTHREAD=1 -MD -MQ tests/unit/liblixexpr-tests.p/libexpr_error_traces.cc.o -MF tests/unit/liblixexpr-tests.p/libexpr_error_traces.cc.o.d -o tests/unit/liblixexpr-tests.p/libexpr_error_traces.cc.o -c ../tests/unit/libexpr/error_traces.cc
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

---

Error logs: `aarch64-darwin`

lixStatic
<pre>      _psl_str_to_utf8lower in libpsl.a(libpsl_la-psl.o)
      _mem_cd_iconveh_internal in libunistring.a(libunistring_la-striconveh.o)
     (maybe you meant: __libiconv_version)
  "_libiconv_close", referenced from:
      _psl_str_to_utf8lower in libpsl.a(libpsl_la-psl.o)
      _libunistring_iconveh_open in libunistring.a(libunistring_la-striconveh.o)
      _libunistring_iconveh_close in libunistring.a(libunistring_la-striconveh.o)
  "_libiconv_open", referenced from:
      _psl_str_to_utf8lower in libpsl.a(libpsl_la-psl.o)
      _libunistring_iconveh_open in libunistring.a(libunistring_la-striconveh.o)
  "_tgetent", referenced from:
      _rl_reset_terminal in libeditline.a(libeditline_la-editline.o)
  "_tgetnum", referenced from:
      _rl_reset_terminal in libeditline.a(libeditline_la-editline.o)
  "_tgetstr", referenced from:
      _rl_reset_terminal in libeditline.a(libeditline_la-editline.o)
ld: symbol(s) not found for architecture arm64
clang++: error: linker command failed with exit code 1 (use -v to see invocation)
[319/324] arm64-apple-darwin-clang++ -Itests/unit/liblixcmd-tests.p -Itests/unit -I../tests/unit -Isrc/libcmd -I../src/libcmd -Isrc/libutil -I../src/libutil -Isrc/libmain -I../src/libmain -Isrc/libexpr -I../src/libexpr -Isrc/libstore -I../src/libstore -fdiagnostics-color=always -D_LIBCPP_HARDENING_MODE=_LIBCPP_HARDENING_MODE_FAST -fpch-instantiate-templates -include-pch tests/unit/liblixcmd-tests.p/precompiled-headers.hh.pch -Wall -Winvalid-pch -std=c++2a -O2 -g -include config.h -Wno-deprecated-declarations -Wimplicit-fallthrough -Werror=switch -Werror=switch-enum -Werror=unused-result -Wdeprecated-copy -Wignored-qualifiers -Werror=suggest-override -D_GLIBCXX_ASSERTIONS=1 -fsanitize=signed-integer-overflow -fsanitize-undefined-trap-on-error -ffile-prefix-map=../src=src -DBOOST_CONTAINER_STATIC_LINK=1 -DBOOST_ALL_NO_LIB -DGTEST_HAS_PTHREAD=1 -MD -MQ tests/unit/liblixcmd-tests.p/libcmd_args.cc.o -MF tests/unit/liblixcmd-tests.p/libcmd_args.cc.o.d -o tests/unit/liblixcmd-tests.p/libcmd_args.cc.o -c ../tests/unit/libcmd/args.cc
ninja: build stopped: subcommand failed.</pre>

sequoia-sq
<pre>    cli::key::revoke::sq_key_revoke
    cli::key::rotate::sq_key_rotate
    cli::key::subkey::add::sq_key_subkey_add
    cli::key::subkey::bind::sq_key_bind
    cli::key::subkey::delete::sq_key_subkey_delete
    cli::key::subkey::expire::sq_key_subkey_expire
    cli::key::subkey::export::sq_subkey_key_export
    cli::key::subkey::password::sq_key_subkey_password
    cli::key::subkey::revoke::sq_key_subkey_revoke
    cli::key::userid::sq_key_userid_add
    cli::key::userid::sq_key_userid_revoke
    cli::pki::vouch::add::sq_pki_vouch_add
    cli::pki::vouch::authorize::sq_pki_vouch_authorize
    cli::pki::vouch::list::sq_pki_vouch_list
    cli::pki::vouch::replay::sq_pki_vouch_replay
    cli::pki::vouch::sq_pki_vouch

test result: FAILED. 72 passed; 28 failed; 0 ignored; 0 measured; 0 filtered out; finished in 3.13s

error: test failed, to rerun pass `--bin sq`</pre>

---

`sequoia-sq` on darwin seems like a sandbox related issue from the remainder of the log to me.

IIRC, `lixStatic` is already broken on master (?).

Reviewed-by: wolfgangwalther <wolfgangwalther@users.noreply.github.com>
