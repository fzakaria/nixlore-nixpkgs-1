From: "schrottkatze" <schrottkatze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: fido2luks
Date: Wed, 14 Feb 2024 20:42:35 +0000
Message-ID: <288865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288865
X-GitHub-Login: schrottkatze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
Enable `boot.initrd.luks.fido2Support` or run `nix shell nixpkgs#fido2luks`

### Build log

[gist link](https://gist.github.com/schrottkatze/c1d61f587c6fc68688fa342186936dc4)

### Notify maintainers

@prusnak @mmahut

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.3-zen1, NixOS, 24.05 (Uakari), 24.05.20240205.faf912b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos, nixos-unstable-small"`
 - channels(jade): `"nixpkgs"`
 - nixpkgs: `/home/jade/.nix-defexpr/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/288865
