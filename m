From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: OctoPrint (FOD hash mismatch)
Date: Thu, 19 Oct 2023 00:13:58 +0000
Message-ID: <261934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261934
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix build nixpkgs#octoprint`

### Build log

```
error: hash mismatch in fixed-output derivation '/nix/store/dnij0v1c6gf63j8ff7dc485yi01xgj0w-source.drv':
         specified: sha256-SYN/BrcukHMDwk70XGu/pO45fSPr/KOEyd4wxtz2Fo0=
            got:    sha256-71uE8JvcS++xH8WSVWj5x0+9s3XIwf3A64c6YtxpSRc=
error: 1 dependencies of derivation '/nix/store/8g2cxkmq1jk6v638lhf684zxzr46imak-python3.10-OctoPrint-1.9.3.drv' failed to build
```

### Additional context

`nix-prefetch-github OctoPrint OctoPrint --rev 1.9.3` also yields the "got" hash.

The hash was last changed in https://github.com/NixOS/nixpkgs/pull/260583.

### Notify maintainers

@NickCao @abbradar @gebner @WhittlesJr @gador 

### Metadata

nixpkgs @ 1ae1ab8d01d53806bfaf96beddd86776d9cd205e

---
GitHub: https://github.com/NixOS/nixpkgs/issues/261934
