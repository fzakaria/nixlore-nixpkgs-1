From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pypi310.pkgs.meson
Date: Thu, 23 May 2024 12:32:11 +0000
Message-ID: <313975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313975
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *pypy310.pkgs.meson*

### Build log

```
error: builder for '/nix/store/7fhrbqp9hknmzlh2jymx654jglkjfmzq-meson-1.4.0.drv' failed with exit code 127;
       last 10 log lines:
       > removed 'test cases/linuxlike/14 static dynamic linkage/meson.build'
       > removed 'test cases/linuxlike/14 static dynamic linkage/main.c'
       > removed directory 'test cases/linuxlike/14 static dynamic linkage'
       > removed 'test cases/osx/7 bitcode/meson.build'
       > removed 'test cases/osx/7 bitcode/libbar.mm'
       > removed 'test cases/osx/7 bitcode/libfoo.m'
       > removed 'test cases/osx/7 bitcode/vis.h'
       > removed 'test cases/osx/7 bitcode/libfile.c'
       > removed directory 'test cases/osx/7 bitcode'
       > /nix/store/xfhkjnpqjwlf6hlk1ysmq3aaq80f3bjj-stdenv-linux/setup: line 1591: python: command not found
       For full logs, run 'nix log /nix/store/7fhrbqp9hknmzlh2jymx654jglkjfmzq-meson-1.4.0.drv'.
```

### Additional context

Add any other context about the problem here.

### Notify maintainers

@FRidh 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.30, NixOS, 24.05 (Uakari), 24.05.20240521.5710852`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos-23.05"`
 - channels(sigmanificient): `""`
 - nixpkgs: `/nix/store/qzjidyx3fip413vg7by6ibl22lwizc68-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/313975
