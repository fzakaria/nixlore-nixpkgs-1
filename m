From: "wrmilling" <wrmilling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s_1_31: 1.31.9+k3s1 -> 1.31.10+k3s1
Date: Thu, 03 Jul 2025 18:36:57 +0000
Message-ID: <422171.c3033196666@nixpkgs.nixlore.dev>
In-Reply-To: <422171@nixpkgs.nixlore.dev>
References: <422171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422171#issuecomment-3033196666
X-GitHub-Login: wrmilling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Might have a problem, but I am about to head out so I have not been able to see why it happened yet:

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 422171`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- k3s_1_31
```
error: hash mismatch in fixed-output derivation '/nix/store/fdbzg8558q3q03c23gpsi5nhfy8xpdli-traefik-crd-27.0.201+up27.0.2.tgz.drv':
        likely URL: https://k3s.io/k3s-charts/assets/traefik-crd/traefik-crd-27.0.201+up27.0.2.tgz
         specified: sha256-1jf5DCmjYeFUV1eOPEQX5qHthLNfwweMUdbVBMrl/V4=
            got:    sha256-JuzsQIoMCP1OdXpROQjW0I/8A32oxEoJ0yV4YBbLl28=
error: hash mismatch in fixed-output derivation '/nix/store/75xin25wq6kczs3gz70xjhh1d6avm2a8-traefik-27.0.201+up27.0.2.tgz.drv':
        likely URL: https://k3s.io/k3s-charts/assets/traefik/traefik-27.0.201+up27.0.2.tgz
         specified: sha256-f8eowKkrYOGFVuvqzHtyOGf0MBawTErO0HNvLEKg6NI=
            got:    sha256-wdo8nakYTjx2mfcRPpQgeyJuMymsO030d/g7LFAOt4k=
error: 2 dependencies of derivation '/nix/store/xxy6vkwz61kpls4kydy4hdz9c10pwzdr-k3s-1.31.10+k3s1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jql5w2wqim2k3x6wln8mfgmi73kagrf2-review-shell.drv' failed to build

```
