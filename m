From: "toast003" <toast003@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: mysql-workbench
Date: Mon, 15 Jan 2024 11:48:32 +0000
Message-ID: <281112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281112
X-GitHub-Login: toast003
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Build `mysql-workbench`

### Build log

https://gist.github.com/toast003/1c61ab22758f4fe72e53e998ea6b63df

### Additional context

Stumbled upon this when upgrading my NixOS flake from 317484b1ead87b9c1b8ac5261a8d2dd748a0492d to 9b19f5e77dd906cb52dade0b7bd280339d2a1f3d

### Notify maintainers
No maintainers so I'll just ping the last person to touch this
@khaneliman

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.52-valve14, NixOS, 24.05 (Uakari), 24.05.20240108.317484b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/store/0g53xyh39z3y90p4d8r341wbqyjy1zhl-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/281112
