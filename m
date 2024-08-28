From: "dahliavkarma" <dahliavkarma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ipu6-drivers
Date: Wed, 28 Aug 2024 14:02:22 +0000
Message-ID: <337943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337943
X-GitHub-Login: dahliavkarma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build package ipu6-drivers-unstable

### Build log

https://gist.github.com/dahliavkarma/6363a76e8d9710d8708bc0868770f33c

### Additional context

Happened directly after rebuild with the new settings below: 
```default.nix
hardware.ipu6.enable = true;
hardware.ipu6.platform = "ipu6";
```

### Notify maintainers

None; @mweinelt dropped maintenance 3 months ago. 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.6, NixOS, 24.05 (Uakari), 24.05.20240824.2527da1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/h95427cj0sswxq6k6v9qhhwnimgnhwhp-source`

```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/337943
