From: "haylinmoore" <haylinmoore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] numbat: 1.15.0 -> 1.16.0
Date: Sun, 16 Mar 2025 19:23:37 +0000
Message-ID: <379172.c2727606457@nixpkgs.nixlore.dev>
In-Reply-To: <379172@nixpkgs.nixlore.dev>
References: <379172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379172#issuecomment-2727606457
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 379172`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- numbat
```
error: hash mismatch in fixed-output derivation '/nix/store/gicfhwvy9xd35cwz0cg6yncmxsxlg5sj-numbat-1.16.0-vendor-staging.drv':
        likely URL: (unknown)
         specified: sha256-DUdJzpCzg6Z3i/COCllddOq7GMsHTHboWJxRx895gJo=
            got:    sha256-EBfhi7puB2To/1GLbXW6Tz1zazDswvh+NqqBkeqRtAI=
error: 1 dependencies of derivation '/nix/store/10h9d9kaknax8g21m36j66c3p8kygn8r-numbat-1.16.0-vendor.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5kjm1ydpm4v1q35ldliaslqlwl8fv75f-numbat-1.16.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1x0mwaic8dwc359nlsk4mc0pp8ydxcy5-review-shell.drv' failed to build
```
I guess one of the artifacts changed?
