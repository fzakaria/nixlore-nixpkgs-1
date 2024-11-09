From: "Anifyuli" <Anifyuli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: icu4c
Date: Sat, 09 Nov 2024 22:43:43 +0000
Message-ID: <354871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354871
X-GitHub-Login: Anifyuli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Install NixOS 24.05
2. Bring back my config based on unstable branch
3. Rebuild my system using `--repair`

### Build log
```
error: builder for '/nix/store/s1vpwxiq14jzfli5q894d79nkyj94sak-icu4c-74.2.drv' failed with exit code 77;
       last 10 log lines:
       > configure flags: --disable-static --prefix=/nix/store/b8glv6c4m12ggixxbx98b38isssrwnnf-icu4c-74.2 --bindir=/nix/store/lqafrbq3phvvvpw3fahzn7vbvl01xibw-icu4c-74.2-dev/bin --sbindir=/nix/store/lqafrbq3phvvvpw3fahzn7vbvl01xibw-icu4c-74.2-dev/sbin --includedir=/nix/store/lqafrbq3phvvvpw3fahzn7vbvl01xibw-icu4c-74.2-dev/include --oldincludedir=/nix/store/lqafrbq3phvvvpw3fahzn7vbvl01xibw-icu4c-74.2-dev/include --mandir=/nix/store/lqafrbq3phvvvpw3fahzn7vbvl01xibw-icu4c-74.2-dev/share/man --infodir=/nix/store/lqafrbq3phvvvpw3fahzn7vbvl01xibw-icu4c-74.2-dev/share/info --docdir=/nix/store/b8glv6c4m12ggixxbx98b38isssrwnnf-icu4c-74.2/share/doc/icu4c --libdir=/nix/store/b8glv6c4m12ggixxbx98b38isssrwnnf-icu4c-74.2/lib --libexecdir=/nix/store/b8glv6c4m12ggixxbx98b38isssrwnnf-icu4c-74.2/libexec --localedir=/nix/store/b8glv6c4m12ggixxbx98b38isssrwnnf-icu4c-74.2/share/locale --disable-debug
       > checking for ICU version numbers... release 74.2, library 74.2, unicode version 15.1
       > checking build system type... x86_64-pc-linux-gnu
       > checking host system type... x86_64-pc-linux-gnu
       > checking whether to build debug libraries... no
       > checking whether to build release libraries... yes
       > checking whether the C compiler works... no
       > configure: error: in `/build/icu/source':
       > configure: error: C compiler cannot create executables
       > See `config.log' for more details
       For full logs, run 'nix log /nix/store/s1vpwxiq14jzfli5q894d79nkyj94sak-icu4c-74.2.drv'.
error: some paths in the output closure of derivation '/nix/store/q0b3pajcfvzj4c20fy0pzaacdfkmwr6h-SDL2-2.30.6.drv' could not be repaired
```
### Additional context

Please fix soon as possible

### Notify maintainers
@7c6f434c @afh

### Metadata
```console
[anifyuli@nixos:/etc/nixos]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.59, NixOS, 24.05 (Uakari), 24.05.6258.dba414932936`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"home-manager, nixos, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/354871
