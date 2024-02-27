From: "toast003" <toast003@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python311Packages.duckdb
Date: Tue, 27 Feb 2024 09:48:38 +0000
Message-ID: <291768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291768
X-GitHub-Login: toast003
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *python311Packages.duckdb*

### Build log
https://gist.github.com/toast003/5420c4fb9b95c4edb5e4dce74b892145

### Additional context

Got this while trying to update my nixpkgs flake to `73de017ef2d18a04ac4bfd0c02650007ccb31c2a`

### Notify maintainers

@cpcloud

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.4, NixOS, 24.05 (Uakari), 24.05.20240223.f012eb6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/store/bg5fbkfa5x53clcjf4p5p92k1l3w8x38-source`


```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/291768
