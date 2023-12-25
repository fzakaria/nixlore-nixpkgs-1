From: "r3n3gad3p3arl" <r3n3gad3p3arl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Steam games fail to launch
Date: Mon, 25 Dec 2023 18:24:45 +0000
Message-ID: <276755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276755
X-GitHub-Login: r3n3gad3p3arl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When the play button is pressed, Steam will briefly act like the game is launching before stopping the process, as if you didn't even try to open a game in the first place. This has happened for every game I tried to launch. This problem has occurred previously, but it was solved by a reboot. I have tried rebooting, updating, and deleting all Steam-related files in my home folder, but nothing has fixed it so far. No errors appear and I can't find any relevant logs, but I've never had to troubleshoot Steam before.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open Steam
2. Attempt to launch a game by pressing the play button

### Expected behavior
Steam launches the game after the play button is pressed.

### Additional context
Steam is installed via the `programs.steam` module.

### Notify maintainers

@jagajaga @jonringer @mkg20001

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.69, NixOS, 24.05 (Uakari), 24.05.20231222.6df37dc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/276755
