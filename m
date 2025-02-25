From: "SkyLeite" <SkyLeite@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moondeck-buddy: init at 1.6.3
Date: Tue, 25 Feb 2025 03:32:02 +0000
Message-ID: <375287.c2680337719@nixpkgs.nixlore.dev>
In-Reply-To: <375287@nixpkgs.nixlore.dev>
References: <375287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375287#issuecomment-2680337719
X-GitHub-Login: SkyLeite
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is failing for me with a hash mismatch.
```
error: hash mismatch in fixed-output derivation '/nix/store/bqq7p6vmjagmsc5frx4p5wgiv25ifchz-source.drv':
         specified: sha256-CcORcojz3jh1UZpq5qjDv+YktXC+F8t+r7E1SFyFkmw=
            got:    sha256-OMgcxRpXhZNfvixq4PTeKfddCTzaqMGaaxaNFOWEnTw=
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 375287`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- moondeck-buddy
