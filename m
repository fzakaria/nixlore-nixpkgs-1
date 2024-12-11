From: "ddogfoodd" <ddogfoodd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fotema: init at 2.4.1
Date: Wed, 11 Dec 2024 23:56:31 +0000
Message-ID: <364392.r2497272978@nixpkgs.nixlore.dev>
In-Reply-To: <364392@nixpkgs.nixlore.dev>
References: <364392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364392#pullrequestreview-2497272978
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

got a hash mismatch

```sh
error: hash mismatch in fixed-output derivation '/nix/store/rwvz4crqpm93xi8fbv11hbnkq6bd06k8-source.drv':
        likely URL: https://github.com/blissd/fotema/archive/refs/tags/v1.18.2.tar.gz
         specified: sha256-JLyJjL1g9H1DZMJE/sDEorUoC1mPks/mTCz3ILTUPY4=
            got:    sha256-5TWvxuktNWx2DJ1NeKaxO2mjZ/QVEYNWsvK36FGAkU0=
error: 1 dependencies of derivation '/nix/store/zm6xp7f9fyqhjpyiaild1h40qzsb1ikk-fotema-1.18.2-vendor-staging.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1q59qkx1d08gy7wd9sa6js5m5lfkmwir-fotema-1.18.2-vendor.drv' failed to build
```
