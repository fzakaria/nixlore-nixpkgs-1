From: "trev-dev" <trev-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: MozillaVPN cannot connect - segmentation fault
Date: Sun, 13 Oct 2024 15:21:25 +0000
Message-ID: <348286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348286
X-GitHub-Login: trev-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Mozilla VPN cannot connect to the VPN service. In the GUI we see "Background service error".  In the CLI we see segmentation fault.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install mozillavpn
2. Try to use it

### Expected behavior
I expect the VPN client to work

### Notify maintainers
CC: @andersk

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.54, NixOS, 24.05 (Uakari), 24.05.5562.1bfbbbe5bbf8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/348286
