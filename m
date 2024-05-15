From: "crftbt" <crftbt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.xserver.windowManager.default Always Prepending "none+"
Date: Wed, 15 May 2024 20:06:53 +0000
Message-ID: <312027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312027
X-GitHub-Login: crftbt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When configuring services.xserver.windowManager.default, none+ appears to always be prepended.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Edit /etc/nixos/configuration.nix and add: services.xserver.windowManager.default = "lxqt+metacity";
2. sudo nixos-rebuild switch.
3. Error presents itself "none+lxqt+metacity".

### Expected behavior
Expecting lxqt+metacity, receiving "none+lxqt+metacity"

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
- system: `"x86_64-linux"`
- host os: `Linux 6.1.88, NixOS, 23.11 (Tapir), 23.11.6759.0638fe2715d9`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.18.1`
- nixpkgs `/nix/var/nix/profiles/per-user/root/channels/nixos`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/312027
