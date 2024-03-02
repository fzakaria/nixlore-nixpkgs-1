From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Using SDDM with custom themes
Date: Sat, 02 Mar 2024 10:34:39 +0000
Message-ID: <292761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292761
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

On unstable, when trying to use a custom theme on SDDM, it fails to load it with this custom error message:
`The theme at "/run/current-system/sw/share/sddm/themes/catppuccin-mocha" requires missing "/nix/store/f03hm28dsz6v0d9zdwdlfmrra25k2w7l-sddm-wrapped/bin/sddm-greeter". Using fallback theme.`

I'm using this custom package for theming: https://github.com/ElysaSrc/nixos-config/blob/main/modules/home/packages/catppuccin-sddm.nix

### Steps To Reproduce
Steps to reproduce the behavior:
1. Use plasma + sddm on unstable (qt6 versions).
2. It loads the default theme, this error shows up.

### Expected behavior
The theme sould load

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/292761
