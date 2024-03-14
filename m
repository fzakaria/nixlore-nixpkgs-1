From: "Schweber" <Schweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `unbound.enable`: add option `trust-ad` to resolv.conf by default
Date: Thu, 14 Mar 2024 06:30:24 +0000
Message-ID: <295804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295804
X-GitHub-Login: Schweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When using unbound, the option `trust-ad` [should be set](https://wiki.archlinux.org/title/Unbound#Local_DNS_server) in resolv.conf.

Can this be added to the unbound module, so that this option is set by default if unbound is set to enabled? Or is this a bad idea?

Maybe this is more relevant now after the support for unbound has been [dropped](https://github.com/NixOS/nixpkgs/issues/295541) by NetworkManager.

### Notify maintainers
@pallix @Janik-Haag

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.0, NixOS, 24.05 (Uakari), 24.05pre596105.0ad13a683344`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/295804
