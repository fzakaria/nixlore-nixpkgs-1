From: "AMS21" <AMS21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: electron-unwrapped-28.2.10
Date: Wed, 10 Apr 2024 19:55:25 +0000
Message-ID: <303189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303189
X-GitHub-Login: AMS21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build electron-unwrapped-28.2.10

### Build log

https://gist.github.com/AMS21/d1d170b31e53e63a4f6a66beb0cae36f
```
log here if short otherwise a link to a gist
```
### Additional context

Failed during configuration builds of mattermost

### Notify maintainers

@magneticflux-
@teutat3s

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.4, NixOS, 24.05 (Uakari), 24.05.20240406.ff0dbd9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/j10523yhkcc34478azkgcl70yzcx6j2j-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/303189
