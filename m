From: "Aehmlo" <Aehmlo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: vte-0.78.0 on Darwin
Date: Wed, 06 Nov 2024 21:56:12 +0000
Message-ID: <354092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354092
X-GitHub-Login: Aehmlo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix build github:NixOS/nixpkgs/4aa36568d413aca0ea84a1684d2d46f55dbabad7#vte`

This fails for me on Darwin but works on NixOS. Looks to me like it's unrelated to #354048, but I haven't gotten very far.

### Build log

[Output of `nix-store -l /nix/store/xsqdbmcwa4rddh4a2qvnjq618hnzm16d-vte-0.78.0.drv`](https://gist.github.com/Aehmlo/027d104c8aa9e7f2ddba79dda38aafc2).

### Additional context

I am rebuilding my `home-manager` configuration using the Nixpkgs revision named above (4aa36568d413aca0ea84a1684d2d46f55dbabad7) with `programs.bash.enableVteIntegration = true;`

### Notify maintainers

@astsmtl @antono

### Metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.5.0, macOS 14.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.1`
 - channels(user): `""`
 - channels(root): `"nixpkgs-24.05"`
 - nixpkgs: `/nix/store/pq1m6x5ilkm3s841g0z0vyrqvmbxc21v-source`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/354092
