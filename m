From: "aftix" <aftix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: eslint
Date: Tue, 03 Sep 2024 17:41:34 +0000
Message-ID: <339301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339301
X-GitHub-Login: aftix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Run `nix build 'github:nixos/nixpkgs/nixpkgs-unstable#eslint'` on a M1 Mac.
2. The build fails

### Build log

https://gist.github.com/aftix/b554703cabf2ef13be1d7051e615dc03

### Additional context

This is the latest commit from nixpkgs-unstable [b833ff0](https://github.com/NixOS/nixpkgs/commit/b833ff01a0d694b910daca6e2ff4a3f26dee478c)

### Notify maintainers

@onny 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.6.0, macOS 14.6.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `""`
 - nixpkgs: `/Users/wcampbel/.local/state/nix/profiles/channels/nixpkgs`

```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/339301
