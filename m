From: "plokid" <plokid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wpsoffice: can not convert to pdf
Date: Sun, 09 Jun 2024 06:35:12 +0000
Message-ID: <318452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318452
X-GitHub-Login: plokid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
can not use export to pdf function

### Steps To Reproduce
Steps to reproduce the behavior:
1. new a doc/docx file
2. export to pdf

### Expected behavior
successfully export to pdf

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/72876162/fe4f30cb-4dff-42bd-9f8f-8d58e5ae89c3)

### Additional context
There might be a explain: https://forums.debiancn.org/t/topic/3930

### Notify maintainers
@mlatus @th0rgal @rewine @pokon548

### Metadata
```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.2-zen1, NixOS, 24.11 (Vicuña), 24.11.20240529.ad57eef`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/qgbn0imyridkb9527v6gnv6z3jzzprb9-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/318452
