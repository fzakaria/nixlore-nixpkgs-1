From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kitty: single-instance not properly working
Date: Fri, 22 Dec 2023 11:18:31 +0000
Message-ID: <276031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276031
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Kitty with the --single-instance or -1 isn't opening with KDE Plasma keyboard shortcut.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Copy the .desktop for kitty to ~/.local/share/applications.
3. Change Exec to be `kitty -1`.
4. Set a shortcut to kitty, eg. Meta+Return.
5. Open the first kitty window with the shortcut.
6. Try opening a second window with the shortcut, it just doesn't open anything.

### Expected behavior
Kitty should open and attach itself to the first window.

### Additional context
It doesn't matter if it is -1 or --single-instance, and the behavior was the same in 23.05. Also, launching via the menu doesn't have this problem.

### Notify maintainers

@tex @rvolosatovs @Luflosi @adamcstephens @kashw2

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.7, NixOS, 24.05 (Uakari), 24.05.20231219.54aac08`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `""`
 - nixpkgs: `/nix/store/50bgi74d890mpkp90w1jwc5g0dw4dccr-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/276031
