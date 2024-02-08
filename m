From: "MrQubo" <MrQubo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/hardened: some packages checks fail in nix build
Date: Thu, 08 Feb 2024 08:20:41 +0000
Message-ID: <287194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287194
X-GitHub-Login: MrQubo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build coreutils

### Build log

```
id: cannot find name for group ID 30000
separator.sh: set-up failure:
ERROR tests/chown/separator.sh (exit status: 99)
```

### Additional context

Seems like the same issue happens in logrotate as well: https://github.com/NixOS/nix/issues/8502

### Notify maintainers

@dasJ 

### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.75-hardened1, NixOS, 24.05 (Uakari), 24.05pre580425.faf912b08657`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(nix): `""`
 - channels(root): `"home-manager, nixos, nixos-hardware, nur"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/287194
