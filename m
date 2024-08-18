From: "natwat123" <natwat123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Flatpaks not working with KDE Discover
Date: Sun, 18 Aug 2024 22:08:35 +0000
Message-ID: <335696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335696
X-GitHub-Login: natwat123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I added discover and flatpak to the config after installing installing v24.05. Packages were initially showing up in Discover but it stopped working all of as sudden.

### Steps To Reproduce
Steps to reproduce the behaviour:
1. I added to kdePackages.discover and flatpak to environment.systemPackages = with pkgs within configuration.nix.
2. Used sudo nixos-rebuild and rebooted my PC.
3. Opened Discover and pressed add flathub.
4. Browsed the available flatpaks and closed the app.
5. I reopened Discover and was greeted by an "NixOS is not configured for installing apps through Discover"
6. I opened Discover settings to install my prefer module as directed but it's blank.

### Expected behaviour
When doing this on v23 it worked with no issue. The apps would install and run fine.

### Screenshots
![Screenshot_20240818_212856](https://github.com/user-attachments/assets/eb9f8380-ba97-471a-99b7-f65299e51697)
![Screenshot_20240818_230748](https://github.com/user-attachments/assets/f7435a19-6119-4e51-a81d-bcfc8247b121)

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.33, NixOS, 24.05 (Uakari), 24.05.1409.cc54fb41d137`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/335696
