From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neomutt: fix and enable strictDeps build
Date: Sat, 31 May 2025 19:40:30 +0000
Message-ID: <412489.c2925653433@nixpkgs.nixlore.dev>
In-Reply-To: <412489@nixpkgs.nixlore.dev>
References: <412489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412489#issuecomment-2925653433
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 412489`

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/15366902962

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-412489-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/qzk2jph949ca2niqr8g6q1ninnpg97md-neomutt-20250113
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-412489-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/7mdj9y6bd49mj23cqcrkg4bcq4k5rdhc-neomutt-20250113
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- neomutt

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- neomutt

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- neomutt

---

Error logs: `x86_64-darwin`

neomutt
<pre>ranlib libaddress.a
hcache/hcache.c:444:22: error: invalid suffix 'x' on integer constant
  444 |   unsigned int ver = HCACHEVER;
      |                      ^
./hcache/hcversion.h:10:20: note: expanded from macro 'HCACHEVER'
   10 | #define HCACHEVER 0x
      |                    ^
clang -L/nix/store/bjwiw0ng3191n6mml97sp390ya4vwk30-gpgme-1.24.2/lib -L/nix/store/ic2639ls3nn4m2a0n764l0nav1jbynfk-libgpg-error-1.51/lib -L/nix/store/drbvclcwprlwyr0l5adg1b2irs881y24-cyrus-sasl-2.1.28/lib -L/nix/store/ginzqhz90g4awx7h8nj8ds7amkwpikhf-neomutt-20250113/lib -L/nix/store/ginzqhz90g4awx7h8nj8ds7amkwpikhf-neomutt-20250113/lib -L/nix/store/ginzqhz90g4awx7h8nj8ds7amkwpikhf-neomutt-20250113/lib -L/nix/store/ginzqhz90g4awx7h8nj8ds7amkwpikhf-neomutt-20250113/lib -L/nix/store/ginzqhz90g4awx7h8nj8ds7amkwpikhf-neomutt-20250113/lib -L/nix/store/ginzqhz90g4awx7h8nj8ds7amkwpikhf-neomutt-20250113/lib -L/nix/store/gf7l76id9931pnshsvvv8izg00hbgaxw-openssl-3.4.1/lib -L/nix/store/lpbrl42mhys7a98zdkjvxz2n03m58b49-libidn2-2.3.8/lib -L/nix/store/399fg829c9s7w1030axag0mi1yn3g2h1-lmdb-0.9.33/lib -L/nix/store/ginzqhz90g4awx7h8nj8ds7amkwpikhf-neomutt-20250113/lib -L/nix/store/ncjkf1qd6ya8rrhn5gnbwns2rg8yc2pj-zstd-1.5.7/lib -L/nix/store/dqgrmwiavjs9wdpcyw3r1xcmhajkp6p9-krb5-1.21.3-lib/lib -dynamic -lgssapi_krb5 -lkrb5 -lk1 error generated.
5crypto -lcom_err  -o pgpewrap pgpewrap.o
make: *** [Makefile:771: hcache/hcache.o] Error 1
make: *** Waiting for unfinished jobs....
ranlib libdebug.a
ranlib libmutt.a
ld: warning: directory not found for option '-L/nix/store/ginzqhz90g4awx7h8nj8ds7amkwpikhf-neomutt-20250113/lib'
ld: warning: directory not found for option '-L/nix/store/ginzqhz90g4awx7h8nj8ds7amkwpikhf-neomutt-20250113/lib'
ld: warning: directory not found for option '-L/nix/store/ginzqhz90g4awx7h8nj8ds7amkwpikhf-neomutt-20250113/lib'
ld: warning: directory not found for option '-L/nix/store/ginzqhz90g4awx7h8nj8ds7amkwpikhf-neomutt-20250113/lib'
ld: warning: directory not found for option '-L/nix/store/ginzqhz90g4awx7h8nj8ds7amkwpikhf-neomutt-20250113/lib'
ld: warning: directory not found for option '-L/nix/store/ginzqhz90g4awx7h8nj8ds7amkwpikhf-neomutt-20250113/lib'
ld: warning: directory not found for option '-L/nix/store/ginzqhz90g4awx7h8nj8ds7amkwpikhf-neomutt-20250113/lib'</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- neomutt

---

Error logs: `aarch64-darwin`

neomutt
<pre>ar cr libcompress.a compress/zlib.o compress/zstd.o compress/compress.o
ranlib libconn.a
ar cr libsidebar.a sidebar/commands.o sidebar/config.o sidebar/expando.o sidebar/functions.o sidebar/observer.o sidebar/sidebar.o sidebar/sort.o sidebar/wdata.o sidebar/window.o
ranlib libcompress.a
ar cr libbcache.a bcache/bcache.o
ranlib libsidebar.a
ranlib libbcache.a
ar cr libhistory.a history/config.o history/dlg_history.o history/expando.o history/functions.o history/history.o
ar cr libcore.a core/account.o core/command.o core/config_cache.o core/dispatcher.o core/mailbox.o core/message.o core/neomutt.o core/tmp.o
hcache/hcache.c:444:22: error: invalid suffix 'x' on integer constant
  444 |   unsigned int ver = HCACHEVER;
      |                      ^
./hcache/hcversion.h:10:20: note: expanded from macro 'HCACHEVER'
   10 | #define HCACHEVER 0x
      |                    ^
1 error generated.
ranlib libhistory.a
ranlib libcore.a
make: *** [Makefile:771: hcache/hcache.o] Error 1
make: *** Waiting for unfinished jobs....</pre>
