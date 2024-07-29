From: "MatthewCash" <MatthewCash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: linuxKernel.packages.linux_6_10.hyperv-daemons
Date: Mon, 29 Jul 2024 00:24:09 +0000
Message-ID: <330749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330749
X-GitHub-Login: MatthewCash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build [`linuxKernel.packages.linux_6_10.hyperv-daemons`](https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=6+10+hyperv+daemons)

### Build log

```
       > Running phase: installPhase
       > install: cannot stat 'hv_fcopy_daemon': No such file or directory
```

### Additional context

https://github.com/torvalds/linux/commit/82b0945ce2c2d636d5e893ad50210875c929f257 replaced `hv_fcopy_daemon` with `hv_fcopy_uio_daemon`.

### Notify maintainers

@peterhoeg 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.9, NixOS, 24.11 (Vicuna), 24.11.19700101.dirty`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/qmh8bas1qni03drm0lnjas2azh7h87cn-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/330749
