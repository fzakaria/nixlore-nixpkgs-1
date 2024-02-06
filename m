From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: anytype: UI not rendering properly
Date: Tue, 06 Feb 2024 11:51:06 +0000
Message-ID: <286733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286733
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
For a while anytype isn't rendering properly anymore (see screenshot).

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run Gnome (with Wayland)
2. Start anytype

### Expected behavior
All UI elements should be fully visible.

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/3314323/e729fd44-c9d8-4ad7-aa12-4e449f3df4c5)

### Additional context
I'm running GNOME with Wayland.

### Notify maintainers
@running-grass

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.2, NixOS, 23.11 (Tapir), 23.11.20240205.9f2ee8c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-21.11"`
 - nixpkgs: `/nix/store/sb3x0gk95v9h285ch8cdqv3gfjp97p1b-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/286733
