From: "Zocker1999NET" <Zocker1999NET@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: usbutils is missing usbreset binary
Date: Wed, 24 Jul 2024 09:57:13 +0000
Message-ID: <329617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329617
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The package `usbutils` is missing the binary `usbreset`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-shell -p usbutils`
2. `usbreset` / `man usbreset` / `man usbreset`

### Expected behavior
I expected that `usbreset` is distributed by the `usbutils` package.
E.g. Debian & Ubuntu’s packages are providing the `usbreset` binary ([source](https://packages.debian.org/bookworm/amd64/usbutils/filelist)).

### Additional context
I assert this as a bug as I assume the package `usbutils` is expected to contain all tools which are provided by its [source](https://github.com/gregkh/usbutils).

### Notify maintainers
@cafkafk 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.40, NixOS, 24.05 (Uakari), 24.05.20240717.c716603`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"home-manager-24.05.tar.gz, nixos-24.05, nixos-hardware"`
 - nixpkgs: `/nix/store/sj9yrq21wbbfr5715hys3laa2qd6x471-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/329617
