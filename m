From: "SamLukeYes" <SamLukeYes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Jenkins service depends on 2 versions of JDK
Date: Tue, 30 Apr 2024 17:17:28 +0000
Message-ID: <308053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308053
X-GitHub-Login: SamLukeYes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`jenkins` depends on the default `jdk` package, but the NixOS module is hard-coded to use `jdk17`

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set `services.jenkins.enable = true`
2. Run `nix-tree` and search `openjdk`

### Expected behavior
Only 1 JDK version should be used. Would be better if it can be configured by user.

### Screenshots
![图片](https://github.com/NixOS/nixpkgs/assets/12882091/687a55c9-4b3b-473c-a4cd-ecaf70696cb0)

### Notify maintainers
@coreyoconnor @earldouglas @NeQuissimus

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.28-xanmod1, NixOS, 24.05 (Uakari), 24.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/308053
