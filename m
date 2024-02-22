From: "patrl" <patrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Megasync: program not installed
Date: Thu, 22 Feb 2024 13:05:05 +0000
Message-ID: <290629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290629
X-GitHub-Login: patrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Installing the [megasync package](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/applications/misc/megasync/default.nix) doesn't make the `megasync` command available. The `megasync` binary is in the nix store, but not symlinked into `/run/current-system/sw/bin/`. Probably relatedly, the NixOS package search webapp says "This package provides no programs".

### Steps To Reproduce
Install `megasync`. Attempt to run `megasync`.

### Expected behavior
`megasync` should be available on the path.

### Notify maintainers

Paging @michojel @bbigras 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.12, NixOS, 24.05 (Uakari), 24.05.20240119.bbe7d8f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos"`
 - channels(patrl): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/290629
