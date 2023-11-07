From: "carloaromando" <carloaromando@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: coder
Date: Tue, 07 Nov 2023 10:40:22 +0000
Message-ID: <266037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266037
X-GitHub-Login: carloaromando
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *coder* (Tested on https://github.com/NixOS/nixpkgs/commit/a0b3b06b7a82c965ae0bb1d59f6e386fe755001d)
`NIXPKGS_ALLOW_UNFREE=1 nix build --impure nixpkgs#coder`

### Build log

[Gist](https://gist.github.com/carloaromando/8bd014e46e520b8eb7edd02ca3b1a483)

### Additional context

- Fails on `x86_64-darwin` with `nixpkgs-unstable` on https://github.com/NixOS/nixpkgs/commit/a0b3b06b7a82c965ae0bb1d59f6e386fe755001d
- Builds correctly if pointing to https://github.com/NixOS/nixpkgs/commit/835736de35faba3e57a7a4becc6b7e472ae72317

### Notify maintainers

@ghuntley @urandom2

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 21.6.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.1`
 - channels(carlo): `"home-manager, nixpkgs"`
 - channels(root): `""`
 - nixpkgs: `/Users/carlo/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/266037
