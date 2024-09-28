From: "Anifyuli" <Anifyuli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Adw-gtk3 window title bar look transparrent in Electron-based apps
Date: Sat, 28 Sep 2024 12:30:14 +0000
Message-ID: <345084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345084
X-GitHub-Login: Anifyuli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
In latest version of Adw-gtk3, window title bar on Electron-based app be weird transparent

### Steps To Reproduce
Steps to reproduce the behavior:
1. Update Adw-gtk3 to latest version (from Nixpkgs)
2. Apply it as usual
3. Open Electron based app
4. Window title bar be weird transparent

### Expected behavior
It looks as usual

### Screenshots
I show screenshots from my installed Electron-based apps, VS Code & YouTube Music by th-ch
![image](https://github.com/user-attachments/assets/65b35f51-8da7-4bc4-a71c-bb495496d49b)
![image](https://github.com/user-attachments/assets/77a33f84-df95-4d8c-bc67-936c51275a56)

### Additional context
I haven't idea sources of this bugs

### Notify maintainers
@ciferkey @r-ryantm

### Metadata
```console
[anifyuli@ThinkPad-X280:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.52, NixOS, 24.11 (Vicuna), 24.11.20240923.30439d9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.7`
 - channels(root): `"home-manager, nixos, nixos-hardware"`
 - nixpkgs: `/nix/store/p2hby44a0qzrnd1vxcpcgfav6160rmcv-source`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/345084
