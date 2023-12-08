From: "itsvic-dev" <itsvic-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: swiftpm
Date: Fri, 08 Dec 2023 22:38:23 +0000
Message-ID: <273020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273020
X-GitHub-Login: itsvic-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *swiftpm*

### Build log

https://gist.github.com/itsvic-dev/4116249007ff141d24a00a999087ee12

### Additional context

The exact package is `swift-tools-support-core`, but I don't know where or what that package is.

### Notify maintainers

@dtzWill @trepetti @dduan @trundle @stephank

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
% nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.64, NixOS, 23.11 (Tapir), 23.11.1494.b4372c4924d9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/273020
