From: "desmond-git" <desmond-git@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ktorrent missing toolbar buttons
Date: Sat, 20 Apr 2024 00:16:23 +0000
Message-ID: <305420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305420
X-GitHub-Login: desmond-git
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I am on the unstable channel, running KDE. 
When I install ktorrent 24.02.2 (kdePackages.ktorrent) some toolbar buttons like start, pause and stop a torrent is missing.
When I try version 23.08.5 (libsForQt5.ktorrent) they are there as expected.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install ktorrent 24.02.2  (kdePackages.ktorrent)
2. Look at the toolbar. There is only new, open and paste icons.
3. Right click and select configure toolbar, there should be a drop down menu for selecting torrent icons but it's missing.

### Screenshots
V.23:
![v23](https://github.com/NixOS/nixpkgs/assets/112279728/3995c278-166a-4f64-94ee-ba0e2dba2e8c)

V.24:
![V24](https://github.com/NixOS/nixpkgs/assets/112279728/960ff823-f985-433e-88f4-f7cb6e53a725)

### Notify maintainers
@ilya-fedin
@K900
@LunNova
@mjm
@NickCao
@SuperSandro2000
@ttuegel

### Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.26, NixOS, 24.05 (Uakari), 24.05pre610435.1042fd8b148a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/305420
