From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vaultwarden.webvault: 2023.12.0 -> 2024.1.0
Date: Sun, 14 Jan 2024 19:02:15 +0000
Message-ID: <280241.c1891042127@nixpkgs.nixlore.dev>
In-Reply-To: <280241@nixpkgs.nixlore.dev>
References: <280241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280241#issuecomment-1891042127
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failing test also fails on hydra:

https://hydra.nixos.org/build/246365247
https://hydra.nixos.org/build/246363615
https://hydra.nixos.org/build/246372674

i locally built the following paths on x86_64-linux:

```
/nix/store/qfl96sxzngpzcf62w3j31l89j0hmf4df-vaultwarden-webvault-2024.1.0
/nix/store/32q662k0ijzgb33a6im2qd5rfmzmj4ay-vm-test-run-vaultwarden-mysql
/nix/store/yvgk8gv0whimlxvz82gj8fkgkqbr1wdq-vm-test-run-vaultwarden-postgresql
/nix/store/hak2wy569b500cazwg7m8pdzpsjigish-vm-test-run-vaultwarden-sqlite
```

ofborg rebuild eval had a booboo, but no other package derivation grep for `webvault`. LGTM
