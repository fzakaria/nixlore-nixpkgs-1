From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdf: 0.2.0 -> 0.3.0
Date: Tue, 03 Jun 2025 13:01:13 +0000
Message-ID: <413528.c2935129438@nixpkgs.nixlore.dev>
In-Reply-To: <413528@nixpkgs.nixlore.dev>
References: <413528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413528#issuecomment-2935129438
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 413528`
Commit: `64a2e40028b6cc807a92db91952b58c9edd2586e`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tdf

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tdf

---

Error logs: `x86_64-linux`

tdf
<pre>        |                     ^~~~
  thirdparty/mujs/jsstring.c:224:13: warning: variable 'i' might be clobbered by 'longjmp' or 'vfork' [-Wclobbered]
    224 |         int i, k, head_len, tail_len;
        |             ^
  thirdparty/mujs/jsstring.c:219:55: warning: argument 's' might be clobbered by 'longjmp' or 'vfork' [-Wclobbered]
    219 | static void Sp_substring_imp(js_State *J, const char *s, int a, int n)
        |                                           ~~~~~~~~~~~~^
  thirdparty/mujs/jsvalue.c: In function 'js_newuserdatax':
  thirdparty/mujs/jsvalue.c:541:20: warning: variable 'prototype' might be clobbered by 'longjmp' or 'vfork' [-Wclobbered]
    541 |         js_Object *prototype = NULL;
        |                    ^~~~~~~~~
  In file included from thirdparty/mujs/one.c:19:
  thirdparty/mujs/jsrepr.c: In function 'js_tryrepr':
  thirdparty/mujs/jsrepr.c:275:58: warning: argument 'error' might be clobbered by 'longjmp' or 'vfork' [-Wclobbered]
    275 | const char *js_tryrepr(js_State *J, int idx, const char *error)
        |                                              ~~~~~~~~~~~~^~~~~

  thread 'main' panicked at /build/tdf-0.3.0-vendor/bindgen-0.71.1/lib.rs:604:27:
  Unable to find libclang: "couldn't find any valid shared libraries matching: ['libclang.so', 'libclang-*.so', 'libclang.so.*', 'libclang-*.so.*'], set the `LIBCLANG_PATH` environment variable to a path where one of these files can be found (invalid: [])"
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace</pre>

---

Error logs: `aarch64-linux`

tdf
<pre>        |                     ^~~~
  thirdparty/mujs/jsstring.c:224:13: warning: variable 'i' might be clobbered by 'longjmp' or 'vfork' [-Wclobbered]
    224 |         int i, k, head_len, tail_len;
        |             ^
  thirdparty/mujs/jsstring.c:219:55: warning: argument 's' might be clobbered by 'longjmp' or 'vfork' [-Wclobbered]
    219 | static void Sp_substring_imp(js_State *J, const char *s, int a, int n)
        |                                           ~~~~~~~~~~~~^
  thirdparty/mujs/jsvalue.c: In function 'js_newuserdatax':
  thirdparty/mujs/jsvalue.c:541:20: warning: variable 'prototype' might be clobbered by 'longjmp' or 'vfork' [-Wclobbered]
    541 |         js_Object *prototype = NULL;
        |                    ^~~~~~~~~
  In file included from thirdparty/mujs/one.c:19:
  thirdparty/mujs/jsrepr.c: In function 'js_tryrepr':
  thirdparty/mujs/jsrepr.c:275:58: warning: argument 'error' might be clobbered by 'longjmp' or 'vfork' [-Wclobbered]
    275 | const char *js_tryrepr(js_State *J, int idx, const char *error)
        |                                              ~~~~~~~~~~~~^~~~~

  thread 'main' panicked at /build/tdf-0.3.0-vendor/bindgen-0.71.1/lib.rs:604:27:
  Unable to find libclang: "couldn't find any valid shared libraries matching: ['libclang.so', 'libclang-*.so', 'libclang.so.*', 'libclang-*.so.*'], set the `LIBCLANG_PATH` environment variable to a path where one of these files can be found (invalid: [])"
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace</pre>
