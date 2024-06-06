From: "torgeirsh" <torgeirsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: avro
Date: Thu, 06 Jun 2024 14:00:38 +0000
Message-ID: <317763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317763
X-GitHub-Login: torgeirsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

The package is already marked broken.

### Build log

https://hydra.nixos.org/build/245807960/nixlog/1

### Additional context

The doctest dependency is constrained to < 0.21, but nixpkgs currently contains 0.22.2. Relaxing the constraint to < 0.23 seems to solve the problem, as the tests run and are green. Is that something that can be patched in nixpkgs, or is a hackage revision or upstream patch a better option?

### Notify maintainers

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.0-35-generic, Ubuntu, 24.04 LTS (Noble Numbat), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixpkgs"`
 ```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/317763
