From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kdenlive: Nearly unreadable text in some panels
Date: Sat, 29 Jun 2024 02:55:24 +0000
Message-ID: <323296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323296
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

From 24.05 and forward, some panels in in kdenlive (In particular the Effects panel) have a black text color, even when using the default dark theme.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install NixOs 24.05
2. Install Kdenlive from nixpkgs (via environment.systemPackages or profile)
3. Look at the "Effects" panel

### Expected behavior

Text should be readable

### Screenshots

In my main computer:
![image](https://github.com/NixOS/nixpkgs/assets/31388299/e636a2d8-c9d2-4e2e-a890-229718966dd5)

In a computer with minimal configuration, with NixOs 24.05 Gnome:
![image](https://github.com/NixOS/nixpkgs/assets/31388299/195e5463-5bc9-46ed-9add-6a6a001115d3)

### Additional context

- This issue does not happen in the flatpak version.
- I have tried `libsForQt5.kdenlive` and `plasma5Packages.kdenlive` in both `24.05` and `nixpkgs-unstable`, doesn't make a difference.
- I tried switching themes and styles, not a single dark theme displays the text correctly
- This does not seem to be affected by desktop environment, it happens in Gnome and sway, at least

### Notify maintainers

@turion

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
$ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.95, NixOS, 24.05 (Uakari), 24.05.20240629.9354f82`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/r5clili0iqprbn4dnngkywsgxm51a5cw-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/323296
