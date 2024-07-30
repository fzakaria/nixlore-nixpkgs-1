From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: siyuan missing fts5 module
Date: Tue, 30 Jul 2024 20:08:17 +0000
Message-ID: <331153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331153
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
the siyuan kernel crashes on startup, crashing then the ui frontend

### Steps To Reproduce
Steps to reproduce the behavior:
1. nix build nixpkgs#siyuan
```
; /nix/store/98331y479f4gls7gg926l4cpxsgq1py7-siyuan-3.0.11/share/siyuan/resources/kernel/SiYuan-Kernel --port 34241 --wd /nix/store/98331y479f4gls7gg926l4cpxsgq1py7-siyuan-3.0.11/share/siyuan/resources
I 2024/07/30 22:00:18 working.go:146: 
      ___                                   ___           ___           ___
     /  /\        ___           ___        /__/\         /  /\         /__/\
    /  /:/_      /  /\         /__/|       \  \:\       /  /::\        \  \:\
   /  /:/ /\    /  /:/        |  |:|        \  \:\     /  /:/\:\        \  \:\
  /  /:/ /::\  /__/::\        |  |:|    ___  \  \:\   /  /:/~/::\   _____\__\:\
 /__/:/ /:/\:\ \__\/\:\__   __|__|:|   /__/\  \__\:\ /__/:/ /:/\:\ /__/::::::::\
 \  \:\/:/~/:/    \  \:\/\ /__/::::\   \  \:\ /  /:/ \  \:\/:/__\/ \  \:\~~\~~\/
  \  \::/ /:/      \__\::/    ~\~~\:\   \  \:\  /:/   \  \::/       \  \:\  ~~~
   \__\/ /:/       /__/:/       \  \:\   \  \:\/:/     \  \:\        \  \:\
     /__/:/        \__\/         \__\/    \  \::/       \  \:\        \  \:\
     \__\/                                 \__\/         \__\/         \__\/
I 2024/07/30 22:00:18 runtime.go:74: kernel is booting:
    * ver [3.0.11]
    * arch [amd64]
    * os [nixos]
    * pid [37275]
    * runtime mode [prod]
    * working directory [/nix/store/98331y479f4gls7gg926l4cpxsgq1py7-siyuan-3.0.11/share/siyuan/resources]
    * read only [false]
    * container [std]
    * database [ver=20220501]
    * workspace directory [/home/me/Documenti/Note]
I 2024/07/30 22:00:18 runtime.go:123: use network proxy [system]
I 2024/07/30 22:00:18 serve.go:115: kernel [pid=37275] http server [127.0.0.1:34241] is booting
F 2024/07/30 22:00:18 database.go:350: create table [asset_contents_fts_case_insensitive] failed: no such module: fts5
```
### Expected behavior
Kernel server start without problems

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.8, NixOS, 24.11 (Vicuna), 24.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.4`
 - channels(me): `"nixos, nixpkgs"`
 - nixpkgs: `/nix/store/yzkx7gx2cn73dh3c7zg5rvgkp3yli1cd-source`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/331153
