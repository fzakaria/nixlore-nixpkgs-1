From: "wrmilling" <wrmilling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s_1_30: 1.30.13+k3s1 -> 1.30.14+k3s1
Date: Sun, 13 Jul 2025 22:55:50 +0000
Message-ID: <422216.c3067361352@nixpkgs.nixlore.dev>
In-Reply-To: <422216@nixpkgs.nixlore.dev>
References: <422216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422216#issuecomment-3067361352
X-GitHub-Login: wrmilling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am getting the same error building locally via nixpkgs-review

```
error: hash mismatch in fixed-output derivation '/nix/store/hk4m16dmhrxh5f55xv6c5vgx2hrpfvn2-traefik-27.0.201+up27.0.2.tgz.drv':
        likely URL: https://k3s.io/k3s-charts/assets/traefik/traefik-27.0.201+up27.0.2.tgz
         specified: sha256-f8eowKkrYOGFVuvqzHtyOGf0MBawTErO0HNvLEKg6NI=
            got:    sha256-wdo8nakYTjx2mfcRPpQgeyJuMymsO030d/g7LFAOt4k=
error: hash mismatch in fixed-output derivation '/nix/store/5af5kvsc5cks485kz2b5gw9f8fhym34w-traefik-crd-27.0.201+up27.0.2.tgz.drv':
        likely URL: https://k3s.io/k3s-charts/assets/traefik-crd/traefik-crd-27.0.201+up27.0.2.tgz
         specified: sha256-1jf5DCmjYeFUV1eOPEQX5qHthLNfwweMUdbVBMrl/V4=
            got:    sha256-JuzsQIoMCP1OdXpROQjW0I/8A32oxEoJ0yV4YBbLl28=
error: 2 dependencies of derivation '/nix/store/n0jfswgslriyymk6gkv12qzz4xk95sng-k3s-1.30.14+k3s1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/invaq7fqavcgkmmilfw3j2w7ddmi0c5w-review-shell.drv' failed to build

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/422216

--------- Report for 'x86_64-linux' ---------
1 package failed to build:
k3s_1_30
```
