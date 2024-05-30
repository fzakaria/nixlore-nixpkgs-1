From: "toimine" <toimine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OpenRCT2 misses its changelog
Date: Thu, 30 May 2024 12:24:20 +0000
Message-ID: <315871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315871
X-GitHub-Login: toimine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Instead there's nothing... There's also another bug, but I feel like it's a separate bug so I'll make another issue.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install the game, open it (you also need a Rollercoaster Tycoon 2 installation to play the game)
2. Click on the logo
3. Click on "Changelog..."

### Expected behavior
Normally you'd see all the changes since newest release.

### Screenshots
![Maim_Screenshot_2024-05-30_17:21:18](https://github.com/NixOS/nixpkgs/assets/62563494/d740985e-67ad-4495-93f7-1d01ea25c453)

### Additional context
If you run the game from console, it spits out `ERROR[/build/source/src/openrct2-ui/windows/Changelog.cpp:285 (ReadFile)]: Unable to read text file` when you click on the changelog button.

### Notify maintainers

@oxzi 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[toimine@adjklfasjga:~/Рабочий стол]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.91, NixOS, 23.11 (Tapir), 23.11.7313.9d29cd266ceb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/315871
