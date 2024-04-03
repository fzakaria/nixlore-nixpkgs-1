From: "theotheroracle" <theotheroracle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python311Packages.psutil on riscv64 qemu
Date: Wed, 03 Apr 2024 20:01:19 +0000
Message-ID: <301340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301340
X-GitHub-Login: theotheroracle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build python311Packages.psutil on riscv64 qemu

### Build log

[python311Packages.psutil-log.txt](https://github.com/NixOS/nixpkgs/files/14857876/python311Packages.psutil-log.txt)

### Additional context

the error seems to be:
OSError: [Errno 25] Inappropriate ioctl for device (originated from ioctl(SIOCETHTOOL))

### Notify maintainers

@jonringer

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
» nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.2-zen2, NixOS, 24.05 (Uakari), 24.05.20240329.d8fe5e6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.21.0`
 - nixpkgs: `/nix/store/cb1gs888vfqxawvc65q1dk6jzbayh3wz-source`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/301340
