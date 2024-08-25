From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fcitx5: missing candidate preview popup in non-posix shells
Date: Sun, 25 Aug 2024 13:59:43 +0000
Message-ID: <337249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337249
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Fcitx5 stopped showing the candidate preview popup on sway (it was working on nixos-23.11) .

### Steps To Reproduce
Steps to reproduce the behavior:
1. build the test vm
`nixos-rebuild build-vm --flake "github:zimward/fcitx5-repro#repro"`
2. start fcitx5
3. enable mozc input
3. start typing in any application

### Expected behavior
A popup with all candidate characters and phrases should be displayed.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context

### Notify maintainers

@poscat0x04
### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.5-zen1, NixOS, 24.11 (Vicuna), 24.11.20240818.8a33541`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/d9gbq853jvbccrz5g3y0irbwgc57w137-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/337249
