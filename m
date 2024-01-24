From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dhcpcd: fails to acquire an IPv4 address
Date: Wed, 24 Jan 2024 23:52:34 +0000
Message-ID: <283628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283628
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

This is tracked upstream: https://github.com/NetworkConfiguration/dhcpcd/issues/291

### Steps To Reproduce

Steps to reproduce the behavior:
1. ```networking.interfaces.enp1s0.useDHCP = true;```

### Expected behavior
`dhcpcd` should acquire the DHCP lease from the server.

### Notify maintainers

@edolstra 

### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.11-hardened1, NixOS, 24.05 (Uakari), 24.05.git.2a7d0d9fe220`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/283628
