From: "likarum" <likarum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: bambu-studio
Date: Wed, 06 Mar 2024 21:38:35 +0000
Message-ID: <293854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293854
X-GitHub-Login: likarum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *bambu-studio*

### Build log


[Gist](https://gist.github.com/likarum/2b142eb9d3b8bf4b3c25fdc5f215c7d9)



### Notify maintainers

@zhaofengli @norpol 

### Metadata



```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.79, NixOS, 24.05 (Uakari), 24.05.20240303.b8697e5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/bjvqq8c79dbi59g7xzcc6lhl0f19m3d7-source`

```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/293854
