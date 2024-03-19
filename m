From: "Easedge" <Easedge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: plasma-browser-integration does not work in chrome or firefox
Date: Tue, 19 Mar 2024 17:31:37 +0000
Message-ID: <297230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297230
X-GitHub-Login: Easedge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
plasma-browser-integration does not work in chrome or firefox

### Steps To Reproduce
Steps to reproduce the behavior:
1. set
```nix
    programs.chromium.enablePlasmaBrowserIntegration = true;
    programs.chromium.plasmaBrowserIntegrationPackage = pkgs.kdePackages.plasma-browser-integration;
```
3. plasma5 and plasma6 wayland session
4. browser intergration say it can not connect the host "No such native application org.kde.plasma.browser_intergraion"

### Expected behavior
it should work fine

### Screenshots
![图片](https://github.com/NixOS/nixpkgs/assets/9009588/60b6679f-7aba-4560-8e26-9328ec503504)

content in this picture said above

### Notify maintainers
@K900

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.22, NixOS, 24.05 (Uakari), 24.05.20240316.c75037b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/7ay2dd0w41iqvrnkx19v4vf4f5kkxvc2-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/297230
