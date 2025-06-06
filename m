From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lens: 2024.11.261604 -> 2025.5.81206
Date: Fri, 06 Jun 2025 00:39:40 +0000
Message-ID: <408617.c2947339063@nixpkgs.nixlore.dev>
In-Reply-To: <408617@nixpkgs.nixlore.dev>
References: <408617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408617#issuecomment-2947339063
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 408617`
Commit: `1b7ba408da48e22409dc7411e48a46043378c896`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- lens
```
error: hash mismatch in fixed-output derivation '/nix/store/8w8xsfs335s70m86bwhr5hx26qzxaisd-Lens-2025.5.81206-latest.x86_64.AppImage.drv':
        likely URL: https://api.k8slens.dev/binaries/Lens-2025.5.81206-latest.x86_64.AppImage
         specified: sha256-JZtG3UWG2kZ8CDArElZE+dhVNBlW1WBSamwSjVpu9rw=
            got:    sha256-AykWbo8uZ/yBmsgX7e/Jn6iUo/Vser5r4kznoNA148s=
```
