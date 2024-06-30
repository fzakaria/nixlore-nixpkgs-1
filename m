From: "NoRePercussions" <NoRePercussions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: static-web-server cross-compiled from aarch64-darwin to gnu64
Date: Sun, 30 Jun 2024 03:59:37 +0000
Message-ID: <323523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323523
X-GitHub-Login: NoRePercussions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior: On an `aarch64-darwin` machine:
`nix build nixpkgs#legacyPackages.aarch64-darwin.pkgsCross.gnu64.static-web-server`

Or equivalently:
`nix build nixpkgs#pkgsCross.gnu64.static-web-server`

Also reproduced locally at commit `175c0dc`, added within the last day of writing .

### Build log

https://gist.github.com/NoRePercussions/43bd31cdccb77139eb900dba8ff45889

### Additional context

This does not occur when running on a `x86_64-linux` machine:
`nix build nixpkgs#pkgsCross.gnu64.static-web-server`

### Notify maintainers

@figsoda 

### Metadata

```console
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.5.0, macOS 14.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/323523
