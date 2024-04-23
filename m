From: "psoldunov" <psoldunov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Deluge is missing tray icon
Date: Tue, 23 Apr 2024 08:22:06 +0000
Message-ID: <306213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306213
X-GitHub-Login: psoldunov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Deluge's tray icon doesn't appear in tray as it normally should

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install deluge (either in systemPackages or as service.deluge.enable = true;)
2. Enable minimizing to tray option in deluge settings

### Expected behavior
Deluge tray icon should appear in tray

### Additional context
Checked on my fedora install, tray icon shows up

### Notify maintainers
@domenkozar 
@ebzzry 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.28, NixOS, 24.05 (Uakari), 24.05pre615148.6143fc5eeb9c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/306213
