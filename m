From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbping: init at 0.6.1
Date: Mon, 03 Mar 2025 23:48:58 +0000
Message-ID: <369929.c2695828362@nixpkgs.nixlore.dev>
In-Reply-To: <369929@nixpkgs.nixlore.dev>
References: <369929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369929#issuecomment-2695828362
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 369929`

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- nping-rs

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- nping-rs

For both systems I get:
```
error: hash mismatch in fixed-output derivation '/nix/store/630k80p865gjg1md8kiw07kp0bxcv834-nping-rs-0.2.0-beta.2-vendor.tar.gz.drv':
         specified: sha256-cUfEUK3VNvbd/JFsmY9mnhjLygHPTLn1CaBQe9F/X3U=
            got:    sha256-8GDZhV7gFttEtBIrz/blMWPcoHagbZSdRCuCSiiWcq4=
```
