From: "plokid" <plokid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hmcl: can not able to install mod and modpack from local file
Date: Fri, 21 Jun 2024 02:12:15 +0000
Message-ID: <321396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321396
X-GitHub-Login: plokid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
can not able to install mod and modpack from local file

### Steps To Reproduce
Steps to reproduce the behavior:
1. All Instances
2. Install a modpack
3. Import from local file
4. crash

### Additional context
error message:
```console
(java:126330): GLib-GIO-ERROR **: 10:10:13.916: No GSettings schemas are installed on the system
[1]    126330 trace trap (core dumped)  hmcl
```
my desktop environment is plasma5(X11)

### Notify maintainers
@Daru-san

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.3-zen1, NixOS, 24.11 (Vicuña), 24.11.20240612.57d6973`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/dydg48djlykksz8cxq0xjplyxpa9pvf4-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/321396
