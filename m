From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KDE Modules are missing in Plasma 6
Date: Fri, 01 Mar 2024 21:33:29 +0000
Message-ID: <292665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292665
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I wont to upgrade two plasmoids to Plasma6 but there are two modules missing somehow:
- org.kde.kcoreaddons
- org.kde.plasma.calendar

Here are the repos:
- https://github.com/Svenum/shutdown_or_switch/tree/plasma6
- https://github.com/Svenum/kde-plasmoid-betterinlineclock/tree/plasma6

### Steps To Reproduce
Steps to reproduce the behavior:
1. Clone the repo:
   ```bash
   git clone https://github.com/Svenum/shutdown_or_switch.git
   cd shutdown_or_switch
   git checkout plasma6
   # OR
   git clone https://github.com/Svenum/kde-plasmoid-betterinlineclock.git
   cd kde-plasmoid-betterinlineclock
   git checkout plasma6
   ```
2. Start the plasmoid
    ``` bash
    plasmoidviewer -a ./plasmoid/
    # OR
    plasmoidviewer -a ./org.kde.plasma.betterinlineclock
    ```
### Expected behavior
Plasmoid start

### Additional context
Plasmoid porting guide:
https://develop.kde.org/docs/plasma/widget/porting_kf6/

My nix plasma config:
https://github.com/Svenum/NixOS-Config/blob/master/modules/desktop/plasma.nix

### Notify maintainers
@K900
@ilya-fedin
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
 - host os: `Linux 6.7.6, NixOS, 24.05 (Uakari), 24.05.20240228.9099616`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/cbbsvzjcqvzlylq9s7p6d2gyxh64q88p-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/292665
