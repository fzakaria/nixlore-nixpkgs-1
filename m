From: "SchahinRohani" <SchahinRohani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgs.pulumi
Date: Mon, 28 Oct 2024 18:37:31 +0000
Message-ID: <351955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351955
X-GitHub-Login: SchahinRohani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build pkgs.pulumi with a flake.nix for a devshell

### Build log
```
error: builder for '/nix/store/fq64fs96qq7lscd3p5sdxpf00gh76zdn-pulumi-3.122.0.drv' failed with exit code 1;
       last 20 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/8ivlsqblr4r2z3317r7lscxvbp9hbmmv-pulumi
       > source root is pulumi/pkg
       > Running phase: patchPhase
       > applying patch /nix/store/928ny7w2l22jva8i0wpfjpckjijzx5dm-6dba7192d134d3b6f7e26dee9205711ccc736fa7.patch
       > patching file cmd/pulumi/new_ai_test.go
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > Running phase: buildPhase
       > Building subPackage ./authhelpers
       > Building subPackage ./backend
       > Building subPackage ./backend/display
       > Building subPackage ./backend/display/internal/terminal
       > Building subPackage ./backend/filestate
       > Building subPackage ./backend/httpstate
       > Building subPackage ./backend/httpstate/client
       > Building subPackage ./backend/state
       > Building subPackage ./cmd/pulumi
       > # github.com/pulumi/pulumi/pkg/v3/cmd/pulumi
       > link: github.com/pgavlin/text/internal/bytealg: invalid reference to internal/bytealg.MaxLen
       For full logs, run 'nix log /nix/store/fq64fs96qq7lscd3p5sdxpf00gh76zdn-pulumi-3.122.0.drv'.
error: 1 dependencies of derivation '/nix/store/qyrld8i53bh7biqcnb91jzrwd70c5djm-nix-shell-env.drv' failed to build
```
### Notify maintainers

@trundle @veehaitch

### Metadata

Might be related to this: https://github.com/pulumi/pulumi/issues/17003

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/351955
