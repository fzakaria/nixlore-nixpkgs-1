From: "mrmagic223325" <mrmagic223325@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `error: opening file '/nix/store/....': No such file or directory` on nix store commands
Date: Wed, 24 Jul 2024 08:50:44 +0000
Message-ID: <329604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329604
X-GitHub-Login: mrmagic223325
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Some nix commands which operate on the store all return the same error message
`error: opening file '/nix/store/pgrnz3yny412l4q8s46kw39jf184gn7q-webcord-vencord-4.9.1.drv': No such file or directory`

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run `nix-collect-garbage -d`, `nix-store --gc` or `nix-store --optimise`
2. Wait for command to finish

### Expected behavior
There shouldn't be any error messages and the command should just succeed.

### Screenshots
![image](https://github.com/user-attachments/assets/8c525a41-e3fe-4979-bd51-02a400276a15)

### Additional context
/

### Notify maintainers
No idea who maintains these commands or the nix store.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.8-zen1, NixOS, 24.11 (Vicuna), 24.11.20240716.ad0b5ee`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.0pre20240709_142e566a`
 - nixpkgs: `/etc/nix/path/nixpkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/329604
