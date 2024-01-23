From: "MangoIV" <MangoIV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hedgedocs "manage_users" does nothing and exists succesfully
Date: Tue, 23 Jan 2024 22:10:52 +0000
Message-ID: <283326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283326
X-GitHub-Login: MangoIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
when running manage_users from hedgedoc, it just exits with exit code 0 and does nothing, nothing helps, can't pass arguments either.

### Steps To Reproduce
Steps to reproduce the behavior:
1. nix shell nixpkgs#hedgedoc
2. nix shell nixpkgs#nodejs
3. manage_users

### Expected behavior

manage_users manages users

### Notify maintainers

@SuperSandro2000

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.8-zen1, NixOS, 24.05 (Uakari), 24.05.20240121.612f972`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix Super) 2.20.0pre20231207_661b025`
 - nixpkgs: `not found`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/283326
