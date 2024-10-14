From: "supercoolspy" <supercoolspy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Awatcher not automatically detected by activitywatch
Date: Mon, 14 Oct 2024 06:18:56 +0000
Message-ID: <348454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348454
X-GitHub-Login: supercoolspy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Awatcher is not automatically detected as am module by activitywatch. I [believe](https://github.com/2e3s/awatcher?tab=readme-ov-file#bundle-with-built-in-activitywatch) this is due to the name.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install activitywatch and awatch
2. Edit ~/.config/activitywatch/aw-qt/aw-qt.toml to autostart aw-awatcher (or awatcher)

### Expected behavior
Awatcher is detected as a module

### Notify maintainers
@aikooo7 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.0, NixOS, 24.11 (Vicuna), 24.11.20240921.9357f4f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.7`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/y6205wq8hxvpqvl8l9d1n9xah01kg0lq-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/348454
