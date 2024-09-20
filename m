From: "luochen1990" <luochen1990@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cursor: MODULE_NOT_FOUND error
Date: Fri, 20 Sep 2024 10:21:35 +0000
Message-ID: <343229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343229
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

1. A new installation of cursor report MODULE_NOT_FOUND error
2. Vim mode cannot be enabled, no such option (not sure if 1 is the reason)
3. Vim plugin from vscode should be auto enabled by cursor but also not working. (not sure if 1 is the reason)

### Steps To Reproduce
Steps to reproduce the behavior:
1.  new installation of cursor
2.  import config from vscode (which has vim plugin enabled).
3.  use `cursor .` to open a directory in terminal
4.  the error message printed

### Expected behavior

No error message, and vim mode works correctly.

### Screenshots

![image](https://github.com/user-attachments/assets/34545430-0bc2-45bf-9b08-6e887017d124)

### Notify maintainers

@sarahec

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"

- system: `"x86_64-linux"`
- host os: `Linux 6.10.9-zen1, NixOS, 24.11 (Vicuna), 24.11.20240914.6ca042d`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.24.6`
- nixpkgs: `/nix/store/cjz8w4dgc3rd2n3dqv5c208vygndjyba-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/343229
