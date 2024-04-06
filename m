From: "Chwiggy" <Chwiggy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gdal 3.8.4
Date: Sat, 06 Apr 2024 15:50:21 +0000
Message-ID: <302137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302137
X-GitHub-Login: Chwiggy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *gdal 3.8.4*

### Build log

[Build Log Gist](https://gist.github.com/Chwiggy/e9346de1ea6163d3d5d01de7d077e783)

### Additional context

Builds, but fails 40 or so tests from pytests

### Notify maintainers

**As Team Geospatial**:
@das-g @imincik @nh2 @nialov @sikmir @willcohen

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
 - host os: `Linux 6.8.2, NixOS, 24.05 (Uakari), 24.05.20240329.d8fe5e6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/cb1gs888vfqxawvc65q1dk6jzbayh3wz-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/302137
