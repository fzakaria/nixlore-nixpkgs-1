From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: alpaca: Not using system GTK theme on NixOS
Date: Tue, 30 Jul 2024 13:58:23 +0000
Message-ID: <331087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331087
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Alpaca does not use system theme configuration. (probably has something to do with flatpak)
Affected:
- GTK4 theme
- GTK4 polarity
- Cursor theme

### Steps To Reproduce
Steps to reproduce the behavior:
1. Have customized NixOS system, example: https://github.com/danth/stylix
2. Set up and run nixpkgs#alpaca on nixos-unstable:

### Expected behavior
App follows system theme settings:
- GTK4 Theme
- GTK4 Polarity
- Cursor theme

### Screenshots
![Screenshot-20240730-155024](https://github.com/user-attachments/assets/2775f7b2-2143-498b-850e-ecf438e02831)

### Notify maintainers
@Aleksanaa

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix run nixpkgs#nix-info -- -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.1, NixOS, 24.11 (Vicuna), 24.11.20240727.b73c222`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/qxf6anli54ij0q1sdlnlgx9hyl658a4v-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/331087
