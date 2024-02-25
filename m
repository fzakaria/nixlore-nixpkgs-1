From: "iam-angel-val" <iam-angel-val@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Plasma global menu/icons-only taskbar don't reflect opened app(s) after a restart
Date: Sun, 25 Feb 2024 06:54:34 +0000
Message-ID: <291301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291301
X-GitHub-Login: iam-angel-val
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
In plasma, the applets "icons-only task manager" (and I assume other task-managers) and "global menu" applets do not reflect the apps that are currently open. Global menu shows nothing, and the task manager shows nothing that isn't pinned (and does not highlight pinned apps that are open either). Behavior goes back to normal if you replace the widgets, but then returns to being buggy after a reboot.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create  a new instance of either a task-manager applet or a global menu applet.
2. Observe that it works fine.
3. Restart.
4. Observe that the applets are broken.

### Expected behavior
The applets reflect the currently opened apps, and show relevant information (global menu, what apps are open)

### Additional context
NixOS 23.11, latest plasma as of today, latest home-manager as of today

### Notify maintainers

Some recent maintainers on plasma-desktop/default.nix:
@Alper-Celik @SuperSandro2000 @nadimkobeissi 

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.68, NixOS, 23.11 (Tapir), 23.11.20231220.d65bcea`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/store/lnbafzxw52r0w55hwbcrsdkvk5fymv3l-source`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/291301
