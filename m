From: "sbourdeauducq" <sbourdeauducq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xorriso fails to build from source
Date: Wed, 20 Mar 2024 02:47:08 +0000
Message-ID: <297342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297342
X-GitHub-Login: sbourdeauducq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Can't build xorriso due to source archive hash mismatch.
```
error: hash mismatch in fixed-output derivation '/nix/store/wbffz7hypb08msdp1zc4bzahh9kg7467-xorriso-1.5.7.tar.gz.drv':
         specified: sha256-hnV3w4f2tKmjIk60Qd7Y+xY432y8Bg+NGh5dAPMY9QI=
            got:    sha256-B7lV3n3e1aF7yJsLxwi8C8m3sBmUUePpCV9KfWRuTm0=
error: 1 dependencies of derivation '/nix/store/8ib1x6r1fxx3s6jrrxl1xjy9yr530c9p-xorriso-1.5.7.drv' failed to build
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Disable the cache.nixos.org substituter
2. nix-shell -p xorriso

### Additional context
nixpkgs 23.11.5408.8ac30a39abc5

### Notify maintainers
@AndersonTorres

---
GitHub: https://github.com/NixOS/nixpkgs/issues/297342
