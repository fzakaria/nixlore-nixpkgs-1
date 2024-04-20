From: "computerscience-person" <computerscience-person@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: peazip 9.6.0
Date: Sat, 20 Apr 2024 13:16:12 +0000
Message-ID: <305546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305546
X-GitHub-Login: computerscience-person
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Build peazip.

### Build log
```
error: builder for '/nix/store/5lja9xns3d8ixm8hm34izh6vm7g9kg9k-peazip-9.6.0.drv' failed with exit code 1;
       last 10 log lines:
       > /build/source/peazip-sources/dev/peach.pas(74260,3) Warning: (5043) Symbol "CommandLine" is deprecated
       > /build/source/peazip-sources/dev/peach.pas(74260,14) Warning: (5043) Symbol "SetCommandLine" is deprecated
       > peach.pas(75477) Fatal: (10026) There were 1 errors compiling module, stopping
       > Fatal: (1018) Compilation aborted
       > Error: /nix/store/sf3dmywp03wa1xm76g6scbf1zv0hicrw-fpc-3.2.2/bin/ppcx64 returned an error exitcode
       > Error: (lazarus) Compile Project, Target: /build/source/peazip-sources/dev/peazip: stopped with exit code 1
       > Error: (lazbuild) failed compiling of project /build/source/peazip-sources/dev/project_peach.lpi
       > Running phase: glibPreInstallPhase
       > Running phase: installPhase
       > install: cannot stat 'dev/peazip': No such file or directory
```
### Notify maintainers

@auroraanna

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
system: "x86_64-linux", multi-user?: yes, version: nix-env (Nix) 2.18.2, channels(root): "nixos", nixpkgs: /home/user/.nix-defexpr/channels/nixpkgs
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/305546
