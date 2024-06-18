From: "huwaireb" <huwaireb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: swift-5.8
Date: Tue, 18 Jun 2024 23:31:42 +0000
Message-ID: <320900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320900
X-GitHub-Login: huwaireb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [!NOTE]
> The issue's fix has been identified and will be solved soon see https://github.com/NixOS/nixpkgs/issues/320900#issuecomment-2225753104

### Steps To Reproduce

`nix build github:nixos/nixpkgs/nixpkgs-unstable#swift`

### Build log
https://hydra.nixos.org/build/262150427/nixlog/3

References: https://github.com/NixOS/nixpkgs/pull/316075#issuecomment-2162404948
Related: #319270 https://github.com/nix-community/home-manager/issues/5550

@dtzWill  @trepetti @dduan @trundle @stephank

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.5.0, macOS 14.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.23.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/320900
