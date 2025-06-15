From: "timon-schelling" <timon-schelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kazumi: 1.7.2 -> 1.7.3
Date: Sun, 15 Jun 2025 00:05:42 +0000
Message-ID: <416725.c2973381737@nixpkgs.nixlore.dev>
In-Reply-To: <416725@nixpkgs.nixlore.dev>
References: <416725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416725#issuecomment-2973381737
X-GitHub-Login: timon-schelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should not include merge commit, rebase.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 416725`
Commit: `0f5b8310e24654de55e1871bcdad6375577455ed`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- kazumi
- kazumi.debug
- kazumi.pubcache
```
error: hash mismatch in fixed-output derivation '/nix/store/g9y3kpnm7nk9lvb2gg528waniq1xsld3-source.drv':
         specified: sha256-Qn8I/Qv2XhE8VBV4/oGi091yW4GIWNrTqOdcUo+AhkI=
            got:    sha256-xsJ7kOhmySPYURTgEI0yoXMOWQRcjbFHueeqOZ7HsbE=
```
