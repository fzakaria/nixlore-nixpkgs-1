From: "dustypomerleau" <dustypomerleau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nodejs_22 on darwin
Date: Tue, 22 Oct 2024 06:03:03 +0000
Message-ID: <350410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350410
X-GitHub-Login: dustypomerleau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build nodejs_22 (currently 22.9.0)

### Build log

Compilation succeeds, but the build fails on tests, ending with:
```
Failed tests:
out/Release/node /private/tmp/nix-build-nodejs-22.9.0.drv-0/node-v22.9.0/test/parallel/test-inspector-ip-detection.js
make: *** [Makefile:560: test-ci-js] Error 1
```

Full log in [this gist](https://gist.github.com/dustypomerleau/baf7d6d759ab05c1273f9fb3bf0c4f66).

### Additional context


### Notify maintainers

@aduh95 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-darwin"`
 - host os: `Darwin 24.0.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-darwin
Additional system types:
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /Users/dustinpomerleau/.config/nix/nix.conf:/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/cqvrm2h1501ambaw9l2509dq5c9ch0b1-lix-2.91.1/share`
 - nixpkgs: `/nix/store/69bhrhj8imx84l6zvdz0zmh3qc8ykwvd-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/350410
