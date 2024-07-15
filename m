From: "LuNeder" <LuNeder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: opencomposite
Date: Mon, 15 Jul 2024 16:18:18 +0000
Message-ID: <327411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327411
X-GitHub-Login: LuNeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hiii :)

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *opencomposite*

### Build log

Full log: [https://gist.github.com/LuNeder/1e89dd9fdef60e117cab202d73a1f1f1](https://gist.github.com/LuNeder/1e89dd9fdef60e117cab202d73a1f1f1)

### Additional context

Add any other context about the problem here.

Stuff like this shows up many times on the log, for many different extensions. Seems to be the cause:
```
: error: #error "GLM: GLM_GTX_matrix_decompose is an experimental extension and may change in the future. Use #define GLM_ENABLE_EXPERIMENTAL before including it, if you really want to use it."
```
Package was updated on #320398

### Notify maintainers

@Scrumplex

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 luana@Luana-X670E  ~  nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.7, NixOS, 24.11 (Vicuna), 24.11.20240701.00d80d1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.4`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/store/j4jzjbr302cw5bl0n3pch5j9bh5qwmaj-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/327411
