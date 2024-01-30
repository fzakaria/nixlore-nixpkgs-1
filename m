From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `boot.loader.systemd-boot.editor` has no effect
Date: Tue, 30 Jan 2024 12:59:33 +0000
Message-ID: <284997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284997
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

See title.

### Steps To Reproduce
1. On nixos-unstable (c002c6aa977ad22c60398daaa9be52f2203d0006), set `boot.loader.systemd-boot.editor = false;`
2. `editor 0` is missing from `/boot/loader/loader.conf`.

### Expected behavior

`editor 0` is present in `/boot/loader/loader.conf`.

### Screenshots
n/a

### Additional context
Regression caused by 4a20af39323e37bb319445521c06383ed73617b8 (which I verified by reverting the commit, and the expected behaviour is restored).

### Notify maintainers

@mic92

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/284997
