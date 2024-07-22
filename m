From: "DUOLabs333" <DUOLabs333@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ncdu 2.4 segfaults on Darwin
Date: Mon, 22 Jul 2024 05:18:13 +0000
Message-ID: <329073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329073
X-GitHub-Login: DUOLabs333
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Exactly what's in the title

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install ncdu while on macOS (the exact method doesn't matter; however, for completeness, I'm using home-manager)
2. Run `ncdu`
3. See segmentation fault

### Expected behavior
That there is no segmentation fault,

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers
@pSub @rodrgz 

### Metadata
```
 - system: `"aarch64-darwin"`
 - host os: `Darwin 20.4.0, macOS 11.3.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/Users/system/.nix-defexpr/channels/nixpkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/329073
