From: "ShalokShalom" <ShalokShalom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Task manager applications do not support the context menu in Wayland
Date: Tue, 26 Mar 2024 13:31:58 +0000
Message-ID: <299190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299190
X-GitHub-Login: ShalokShalom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Hi there :)

I have a setup here on Plasma 6 unstable, that does not appear to support the right click context menu on Wayland for any of the task manager widgets anymore. 

It does not matter which of the alternatives (Icon only, Windows list, Task manager) and it does work fine in an X11 session. 

### Steps To Reproduce
Steps to reproduce the behavior:
1. https://paste.ee/p/0dSfh
2. https://paste.ee/p/neHcS


### Expected behavior
Right click menu to appear 

### Additional context
I also experience another issue, that might be related to it. 
Most of the times, when I rebuild, it renders the fixed (pinned) elements of the taskbar without logos and I need to restart Plasma, in order to fix this. 

This also results in me not being able to start applications anymore from the menu, but only from the command line. 

### Notify maintainers

@ilya-fedin
@K900
@LunNova
@mjm
@NickCao
@SuperSandro2000
@ttuegel

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.22, NixOS, 24.05 (Uakari), 24.05pre601756.44d0940ea560`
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
GitHub: https://github.com/NixOS/nixpkgs/issues/299190
