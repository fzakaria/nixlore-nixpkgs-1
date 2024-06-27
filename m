From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] envoy: 1.30.2 -> 1.30.3
Date: Thu, 27 Jun 2024 15:29:32 +0000
Message-ID: <322912.c2195023143@nixpkgs.nixlore.dev>
In-Reply-To: <322912@nixpkgs.nixlore.dev>
References: <322912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322912#issuecomment-2195023143
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix build --system aarch64-linux --eval-store auto --store ssh-ng://oracle-lon01 -f . envoy.deps
warning: found empty hash, assuming 'sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA='
error: hash mismatch in fixed-output derivation '/nix/store/pszac1ifsmr4ydcqm6frv1vxkcbyshli-envoy-1.30.3-deps.tar.gz.drv':
         specified: sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
            got:    sha256-9GqVpWkMHP9nb5EZHjGKixkWazi//oLlIUum45xTvoM=

[lukegb@nausicaa:~/Projects/nixpkgs]$ nix build --system aarch64-linux --eval-store auto --store ssh-ng://aarch64.nixos.community -f . envoy.deps
warning: found empty hash, assuming 'sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA='
error: hash mismatch in fixed-output derivation '/nix/store/pszac1ifsmr4ydcqm6frv1vxkcbyshli-envoy-1.30.3-deps.tar.gz.drv':
         specified: sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
            got:    sha256-9GqVpWkMHP9nb5EZHjGKixkWazi//oLlIUum45xTvoM=
```
