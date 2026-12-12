From: "MoraxycBot" <MoraxycBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cliproxyapi: 8.1.20 -> 8.1.23
Date: Sat, 12 Dec 2026 06:23:39 +0000
Message-ID: <601175.c7646279894@nixpkgs.nixlore.dev>
In-Reply-To: <601175@nixpkgs.nixlore.dev>
References: <601175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601175#issuecomment-7646279894
X-GitHub-Login: MoraxycBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 601175`
Commit: [`e9f708f6bb2ac3ae055ae2f36d03da9163ec659b`](https://github.com/NixOS/nixpkgs/commit/e9f708f6bb2ac3ae055ae2f36d03da9163ec659b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e9f708f6bb2ac3ae055ae2f36d03da9163ec659b..pull/601175/head))
Merge: [`d945010f2c05401d4e943c76c7949fb4d782f6f9`](https://github.com/NixOS/nixpkgs/commit/d945010f2c05401d4e943c76c7949fb4d782f6f9)

Logs: https://github.com/Moraxyc/nixpkgs-review-gha/actions/runs/48940532494/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/144hf1fc1if1s46yzj1f9k6d4i4lcq64-cliproxyapi-8.1.23
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/bdikwx8sasyf844l5v3xmvpw0ysh5rgr-cliproxyapi-8.1.23
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/h1wzbdv6frnarlmsqjvf711xjqcf9jwa-cliproxyapi-8.1.23
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- cliproxyapi

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- cliproxyapi

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- cliproxyapi
