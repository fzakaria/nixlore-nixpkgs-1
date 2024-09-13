From: "quantum9Innovation" <quantum9Innovation@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Hyprscroller not detected by Hyprland
Date: Fri, 13 Sep 2024 02:28:02 +0000
Message-ID: <341476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341476
X-GitHub-Login: quantum9Innovation
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When using the Hyprscroller package provided by nixpkgs-unstable, recent changes have resulted in the package not being detected by Hyprland.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Pass Hyprscroller package (from nixpkgs-unstable) as Hyprland plugin in NixOS configuration
2. Hyprland will report error "hyprscroller plugin not found"

### Expected behavior
Hyprscroller should be detected and work with the latest version of Hyprland, as it did before recent updates.

### Additional context
Hyprscroller was previously working with Hyprland v0.43 on my system, so I'm guessing this issue was caused by a recent update of the Hyprscroller package (specifically https://github.com/NixOS/nixpkgs/pull/340620). Not sure exactly why this caused an issue.

### Notify maintainers

@donovanglover

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.7-zen1, NixOS, 24.11 (Vicuna), 24.11.20240906.574d1ea`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/5w3dp0m37794iffsbm9vd9f1xmmhda6i-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/341476
