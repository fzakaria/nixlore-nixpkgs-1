From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: QTPass segfaults
Date: Fri, 23 Aug 2024 12:05:53 +0000
Message-ID: <336760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336760
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`qtpass` segfaults at startup

### Steps To Reproduce

Steps to reproduce the behavior:
1. execute `qtpass` in shell

### Expected behavior

QTPass starts

### Notify maintainers

@hrdinka 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`                                                                                                                                                                                                                                                    
 - host os: `Linux 6.6.46, NixOS, 24.05 (Uakari), 24.05.git.797f7dc49e0b`                                                                                                                                                                                                      
 - multi-user?: `yes`                                                                                                                                                                                                                                                          
 - sandbox: `yes`                                                                                                                                                                                                                                                              
 - version: `nix-env (Nix) 2.18.5`                                                                                                                                                                                                                                             
 - nixpkgs: `/var/src/nixpkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/336760
