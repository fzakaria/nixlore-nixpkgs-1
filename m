From: "ShalokShalom" <ShalokShalom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rustdesk does not work on ARM64
Date: Tue, 02 Jan 2024 09:17:18 +0000
Message-ID: <278234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278234
X-GitHub-Login: ShalokShalom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I just tried to install Rustdesk on my Pi4 setup.
It does fail to rebuild, since libsciter is not available on AARCH64.

This is deviating from the intended purpose of Rustdesk, which is explicitly meant to run on Raspberry Pi.

### Steps To Reproduce
Steps to reproduce the behavior:
1. add Rustdesk to your configuration on an AARCH64 system
2. run sudo nixos-rebuild switch

### Expected behavior
Rustdesk rebuilds and is available

### Screenshots
![Screenshot_20240102_095756-1](https://github.com/NixOS/nixpkgs/assets/6344099/b95db31b-18e3-4461-a62b-1aa67e70418a)

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"aarch64-linux"`
 - host os: `Linux 6.1.69, NixOS, 23.11 (Tapir), 23.11.2413.32f63574c85f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```
Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/278234
