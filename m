From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ldmud: 3.6.7 -> 3.6.8
Date: Sun, 13 Jul 2025 15:39:31 +0000
Message-ID: <424458.c3067118858@nixpkgs.nixlore.dev>
In-Reply-To: <424458@nixpkgs.nixlore.dev>
References: <424458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424458#issuecomment-3067118858
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 424458`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/16250687437

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-424458-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/spy3h4yi081pz7kx1q2i2ix7sv2jwkpv-ldmud-3.6.8 \
  /nix/store/inbj10w4hw41lp2hrs4cs4rj67qdgmyf-ldmud-3.6.8
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-424458-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/l9mpfxx922yz8kvvcifj4vb812fcsa2g-ldmud-3.6.8 \
  /nix/store/nx1wml91fc7aa3isj7gyl5psh9bxmg09-ldmud-3.6.8
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- ldmud
- ldmud-full

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- ldmud
- ldmud-full

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- ldmud
- ldmud-full

---

Error logs: `x86_64-darwin`

ldmud
<pre>      _remove_interactive in comm.o
      _f_configure_interactive in comm.o
      _set_encoding in comm.o
      _f_configure_driver in efuns.o
      _iconv_error_handler in files.o
      _set_input_source in lex.o
      _close_input_source in lex.o
      ...
  "_iconv_open", referenced from:
      _iconv_opt_open in comm.o
      _set_encoding in comm.o
      _iconv_opt_open in efuns.o
      _v_read_file in files.o
      _get_file_encoding in files.o
      _v_write_file in files.o
      _set_input_source in lex.o
      ...
ld: symbol(s) not found for architecture x86_64
clang: error: linker command failed with exit code 1 (use -v to see invocation)
make: *** [Makefile:127: ldmud] Error 1</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- ldmud
- ldmud-full

---

Error logs: `aarch64-darwin`

ldmud
<pre>      _remove_interactive in comm.o
      _f_configure_interactive in comm.o
      _set_encoding in comm.o
      _f_configure_driver in efuns.o
      _iconv_error_handler in files.o
      _set_input_source in lex.o
      _close_input_source in lex.o
      ...
  "_iconv_open", referenced from:
      _iconv_opt_open in comm.o
      _set_encoding in comm.o
      _iconv_opt_open in efuns.o
      _v_read_file in files.o
      _get_file_encoding in files.o
      _v_write_file in files.o
      _set_input_source in lex.o
      ...
ld: symbol(s) not found for architecture arm64
clang: error: linker command failed with exit code 1 (use -v to see invocation)
make: *** [Makefile:127: ldmud] Error 1</pre>
