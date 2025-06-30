From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tup: Fix static build
Date: Mon, 30 Jun 2025 07:00:12 +0000
Message-ID: <420878.c3018024995@nixpkgs.nixlore.dev>
In-Reply-To: <420878@nixpkgs.nixlore.dev>
References: <420878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420878#issuecomment-3018024995
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 420878`

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/15966009264

---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 3 packages built:

- tup
- tup.bin
- tup.man

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 3 packages built:

- tup
- tup.bin
- tup.man

---
### `x86_64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- tup
- tup.bin
- tup.man

---

Error logs: `x86_64-darwin`

tup
<pre>  bootstrap CC  -DTUP_SERVER="fuse" -DPCRE2_CODE_UNIT_WIDTH=8 -DHAVE_CONFIG_H ../src/pcre/pcre2_string_utils.c
  bootstrap CC  -DTUP_SERVER="fuse" -DPCRE2_CODE_UNIT_WIDTH=8 -DHAVE_CONFIG_H ../src/pcre/pcre2_study.c
  bootstrap CC  -DTUP_SERVER="fuse" -DPCRE2_CODE_UNIT_WIDTH=8 -DHAVE_CONFIG_H ../src/pcre/pcre2_substitute.c
  bootstrap CC  -DTUP_SERVER="fuse" -DPCRE2_CODE_UNIT_WIDTH=8 -DHAVE_CONFIG_H ../src/pcre/pcre2_substring.c
  bootstrap CC  -DTUP_SERVER="fuse" -DPCRE2_CODE_UNIT_WIDTH=8 -DHAVE_CONFIG_H ../src/pcre/pcre2_tables.c
  bootstrap CC  -DTUP_SERVER="fuse" -DPCRE2_CODE_UNIT_WIDTH=8 -DHAVE_CONFIG_H ../src/pcre/pcre2_ucd.c
  bootstrap CC  -DTUP_SERVER="fuse" -DPCRE2_CODE_UNIT_WIDTH=8 -DHAVE_CONFIG_H ../src/pcre/pcre2_valid_utf.c
  bootstrap CC  -DTUP_SERVER="fuse" -DPCRE2_CODE_UNIT_WIDTH=8 -DHAVE_CONFIG_H ../src/pcre/pcre2_xclass.c
  bootstrap CC  -DTUP_SERVER="fuse" -DPCRE2_CODE_UNIT_WIDTH=8 -DHAVE_CONFIG_H ../src/tup/server/fuse_fs.c
  bootstrap CC  -DTUP_SERVER="fuse" -DPCRE2_CODE_UNIT_WIDTH=8 -DHAVE_CONFIG_H ../src/tup/server/fuse_server.c
  bootstrap CC  -DTUP_SERVER="fuse" -DPCRE2_CODE_UNIT_WIDTH=8 -DHAVE_CONFIG_H ../src/tup/server/master_fork.c
  bootstrap CC  -DTUP_SERVER="fuse" -DPCRE2_CODE_UNIT_WIDTH=8 -DHAVE_CONFIG_H ../src/tup/server/symlink.c
  bootstrap CC  -DTUP_SERVER="fuse" -DPCRE2_CODE_UNIT_WIDTH=8 -DHAVE_CONFIG_H ../src/compat/dummy.c
  bootstrap CC  -DTUP_SERVER="fuse" -DPCRE2_CODE_UNIT_WIDTH=8 -DHAVE_CONFIG_H ../src/compat/clearenv.c
  bootstrap CC  -DTUP_SERVER="fuse" -DPCRE2_CODE_UNIT_WIDTH=8 -DHAVE_CONFIG_H ../src/sqlite3/sqlite3.c
  bootstrap LD tup  -lm
dyld[7696]: Library not loaded: /usr/local/lib/libfuse.2.dylib
  Referenced from: <BAA44A7B-07F2-3D12-A83C-1F62AA179A37> /private/tmp/nix-build-tup-0.8.drv-0/source/build/tup
  Reason: tried: '/usr/local/lib/libfuse.2.dylib' (no such file), '/usr/lib/libfuse.2.dylib' (no such file, not in dyld cache)
/nix/store/y9zs11njllz45i8bvyx3xmylnmas853y-stdenv-darwin/setup: line 1772:  7696 Abort trap: 6           ./build/tup init</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- tup
- tup.bin
- tup.man

---

Error logs: `aarch64-darwin`

tup
<pre>  bootstrap CC  -DTUP_SERVER="fuse" -DPCRE2_CODE_UNIT_WIDTH=8 -DHAVE_CONFIG_H ../src/pcre/pcre2_string_utils.c
  bootstrap CC  -DTUP_SERVER="fuse" -DPCRE2_CODE_UNIT_WIDTH=8 -DHAVE_CONFIG_H ../src/pcre/pcre2_study.c
  bootstrap CC  -DTUP_SERVER="fuse" -DPCRE2_CODE_UNIT_WIDTH=8 -DHAVE_CONFIG_H ../src/pcre/pcre2_substitute.c
  bootstrap CC  -DTUP_SERVER="fuse" -DPCRE2_CODE_UNIT_WIDTH=8 -DHAVE_CONFIG_H ../src/pcre/pcre2_substring.c
  bootstrap CC  -DTUP_SERVER="fuse" -DPCRE2_CODE_UNIT_WIDTH=8 -DHAVE_CONFIG_H ../src/pcre/pcre2_tables.c
  bootstrap CC  -DTUP_SERVER="fuse" -DPCRE2_CODE_UNIT_WIDTH=8 -DHAVE_CONFIG_H ../src/pcre/pcre2_ucd.c
  bootstrap CC  -DTUP_SERVER="fuse" -DPCRE2_CODE_UNIT_WIDTH=8 -DHAVE_CONFIG_H ../src/pcre/pcre2_valid_utf.c
  bootstrap CC  -DTUP_SERVER="fuse" -DPCRE2_CODE_UNIT_WIDTH=8 -DHAVE_CONFIG_H ../src/pcre/pcre2_xclass.c
  bootstrap CC  -DTUP_SERVER="fuse" -DPCRE2_CODE_UNIT_WIDTH=8 -DHAVE_CONFIG_H ../src/tup/server/fuse_fs.c
  bootstrap CC  -DTUP_SERVER="fuse" -DPCRE2_CODE_UNIT_WIDTH=8 -DHAVE_CONFIG_H ../src/tup/server/fuse_server.c
  bootstrap CC  -DTUP_SERVER="fuse" -DPCRE2_CODE_UNIT_WIDTH=8 -DHAVE_CONFIG_H ../src/tup/server/master_fork.c
  bootstrap CC  -DTUP_SERVER="fuse" -DPCRE2_CODE_UNIT_WIDTH=8 -DHAVE_CONFIG_H ../src/tup/server/symlink.c
  bootstrap CC  -DTUP_SERVER="fuse" -DPCRE2_CODE_UNIT_WIDTH=8 -DHAVE_CONFIG_H ../src/compat/dummy.c
  bootstrap CC  -DTUP_SERVER="fuse" -DPCRE2_CODE_UNIT_WIDTH=8 -DHAVE_CONFIG_H ../src/compat/clearenv.c
  bootstrap CC  -DTUP_SERVER="fuse" -DPCRE2_CODE_UNIT_WIDTH=8 -DHAVE_CONFIG_H ../src/sqlite3/sqlite3.c
  bootstrap LD tup  -lm
dyld[5005]: Library not loaded: /usr/local/lib/libfuse.2.dylib
  Referenced from: <8F171921-D9AA-336D-A7C5-8457CE8F65DB> /private/tmp/nix-build-tup-0.8.drv-0/source/build/tup
  Reason: tried: '/usr/local/lib/libfuse.2.dylib' (no such file), '/usr/lib/libfuse.2.dylib' (no such file, not in dyld cache)
/nix/store/rc2ghg881pd2j4np3jq8plk7vdavx1xh-stdenv-darwin/setup: line 1772:  5005 Abort trap: 6           ./build/tup init</pre>
