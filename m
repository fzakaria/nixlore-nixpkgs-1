From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsCross.gnu64.perl538Packages.IOTty
Date: Thu, 30 May 2024 20:53:17 +0000
Message-ID: <315990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315990
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `pkgsCross.gnu64.perl538Packages.IOTty` on `aarch64-linux`

### Build log
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
unpacking source archive /nix/store/c7qaziknv08lvxp2q3cy3aa76fbrzhfw-IO-Tty-1.17.tar.gz
source root is IO-Tty-1.17
setting SOURCE_DATE_EPOCH to timestamp 1668197701 of file IO-Tty-1.17/META.yml
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
applying patch /nix/store/5cw5xxqkyjc62qa35z2spx4zdgvxb2kw-IO-Tty-fix-makefile.patch
patching file Makefile.PL
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: configurePhase
patching ./t/test.t...
patching ./t/pty_get_winsize.t...
Can't load module IO, dynamic loading not available in this perl.
  (You may need to build a new perl executable which either supports
  dynamic loading or has the IO module statically linked into it.)
 at /nix/store/jvw3rq8h7mjindalmi7z58sknvdykfl2-perl-x86_64-unknown-linux-gnu-5.38.2/lib/perl5/5.38.2/x86_64-linux/IO/Handle.pm line 268.
Compilation failed in require at /nix/store/jvw3rq8h7mjindalmi7z58sknvdykfl2-perl-x86_64-unknown-linux-gnu-5.38.2/lib/perl5/5.38.2/x86_64-linux/IO/Handle.pm line 268.
BEGIN failed--compilation aborted at /nix/store/jvw3rq8h7mjindalmi7z58sknvdykfl2-perl-x86_64-unknown-linux-gnu-5.38.2/lib/perl5/5.38.2/x86_64-linux/IO/Handle.pm line 268.
Compilation failed in require at /nix/store/jvw3rq8h7mjindalmi7z58sknvdykfl2-perl-x86_64-unknown-linux-gnu-5.38.2/lib/perl5/5.38.2/x86_64-linux/IO/Seekable.pm line 100.
BEGIN failed--compilation aborted at /nix/store/jvw3rq8h7mjindalmi7z58sknvdykfl2-perl-x86_64-unknown-linux-gnu-5.38.2/lib/perl5/5.38.2/x86_64-linux/IO/Seekable.pm line 100.
Compilation failed in require at /nix/store/jvw3rq8h7mjindalmi7z58sknvdykfl2-perl-x86_64-unknown-linux-gnu-5.38.2/lib/perl5/5.38.2/x86_64-linux/IO/File.pm line 132.
BEGIN failed--compilation aborted at /nix/store/jvw3rq8h7mjindalmi7z58sknvdykfl2-perl-x86_64-unknown-linux-gnu-5.38.2/lib/perl5/5.38.2/x86_64-linux/IO/File.pm line 132.
Compilation failed in require at Makefile.PL line 12.
BEGIN failed--compilation aborted at Makefile.PL line 12.
/nix/store/wdlw5c0qicvqbmfc74dmfliq8srngfh4-stdenv-linux/setup: line 74: pop_var_context: head of shell_variables not a function context
/nix/store/wdlw5c0qicvqbmfc74dmfliq8srngfh4-stdenv-linux/setup: line 1244: pop_var_context: head of shell_variables not a function context
/nix/store/wdlw5c0qicvqbmfc74dmfliq8srngfh4-stdenv-linux/setup: line 1579: pop_var_context: head of shell_variables not a function context
```
### Additional context

Add any other context about the problem here.

### Notify maintainers

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"aarch64-linux"`
 - host os: `Linux 5.15.156, NixOS, 24.05 (Uakari), 24.05.20240418.bc279bb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/run/current-system/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/315990
