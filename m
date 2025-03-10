From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xdas: init at 0.2.1
Date: Mon, 10 Mar 2025 15:44:20 +0000
Message-ID: <366785.c2711034601@nixpkgs.nixlore.dev>
In-Reply-To: <366785@nixpkgs.nixlore.dev>
References: <366785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366785#issuecomment-2711034601
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 366785`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python312Packages.xdas
- python312Packages.xdas.dist
- python312Packages.xinterp
- python312Packages.xinterp.dist

  :white_check_mark: 2 packages built:

- python312Packages.seisbench
- python312Packages.seisbench.dist
```
error: hash mismatch in fixed-output derivation '/nix/store/2mf933c9za144p50s559zvlpv4031xfp-xinterp-0.1.2-vendor.tar.gz.drv':
         specified: sha256-kUPmHvEQ8hyt/04k7GBrYEB5M//PlgE0iFhDCCgmwQo=
            got:    sha256-NryjI9mfX7trqoAazwUPXn2UB3e3QnAMBm08HtV14f4=
```
You need to use `rustPlatform.fetchCargoVendor`.
