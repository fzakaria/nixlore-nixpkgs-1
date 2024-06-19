From: "multivac61" <multivac61@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: bitwarden-cli
Date: Wed, 19 Jun 2024 10:55:48 +0000
Message-ID: <320997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320997
X-GitHub-Login: multivac61
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build bitwarden-cli on aarch64-darwin on unstable

### Build log

![CleanShot 2024-06-19 at 10 54 40@2x](https://github.com/NixOS/nixpkgs/assets/4436129/a83e219f-54f1-4e56-95de-6b93ebe7b0fa)


### Additional context

Add any other context about the problem here.

### Notify maintainers

@dotlambda 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.5.0, macOS 14.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.22.1`
 - channels(root): `"unstable"`
 - nixpkgs: `/nix/store/5w7nhyvrgsa81h0kyifmbl6j97hvlzh5-source`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/320997
