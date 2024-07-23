From: "pbozeman" <pbozeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: helmfile-wrapped
Date: Tue, 23 Jul 2024 01:57:02 +0000
Message-ID: <329306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329306
X-GitHub-Login: pbozeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build helmfile-wrapped

### Build log

```
error: hash mismatch in fixed-output derivation '/nix/store/x1wjzah5164254gz0zmm72dbxw6rd02i-helmfile-0.166.0-go-modules.drv':
         specified: sha256-aQ/g7MWMWvxRcTHPUYRGjaaPX9ZH6m+TJ6BdsFeGOsY=
            got:    sha256-d3nehcAVLr0nx1ZaJm5P0QV4ozOAwXL1sA62QtBP7r4=
```

### Additional context

This works on nixos, but on nix-darwin the build fails. It was introduced in 158d1f7caa19d628169a5ab78a6c31204eb935fb. The packages builds fine on the previous commit.

### Notify maintainers

@NickCao 

### Metadata


Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.


```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.5.0, macOS 14.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/329306
