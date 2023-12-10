From: "EthanHarp" <EthanHarp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Carla-Patchbay lv2 shows Carla-Rack gui
Date: Sun, 10 Dec 2023 19:58:35 +0000
Message-ID: <273403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273403
X-GitHub-Login: EthanHarp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Loading the Carla-Patchbay lv2 plugin shows the wrong gui (Carla-Rack). There should be tabs that allow you to switch between the rack and patchbay view but those do not appear. Loading the app instead of the plugin loads the correct frontend, but even opening the Carla-Patchbay lv2 in the Carla app loads the wrong frontend.

### Steps To Reproduce
1. Open a program that can load plugins (Ardour, Carla, etc.)
2. Load Carla-Patchbay in it

### Expected behavior
Expected the plugin to have tabs to switch between rack and patchbay view
### Screenshots
If applicable, add screenshots to help explain your problem.
![image](https://github.com/NixOS/nixpkgs/assets/78040195/7850c58c-451a-43db-a655-50798100f8b6)

### Additional context

### Notify maintainers
@minijackson 

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.4, NixOS, 24.05 (Uakari), 24.05.20231204.2c7f3c0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/273403
