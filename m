From: "DuskyElf" <DuskyElf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bun: init configHook & fetchDeps
Date: Sat, 21 Feb 2026 17:16:11 +0000
Message-ID: <376299.c3939113832@nixpkgs.nixlore.dev>
In-Reply-To: <376299@nixpkgs.nixlore.dev>
References: <376299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376299#issuecomment-3939113832
X-GitHub-Login: DuskyElf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 376299 --package opencode --package opencode-desktop`
Commit: `7d44e4fcff590a2d7b05abc14fbb370b8ea54e05`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- opencode
- opencode-desktop
```
error: hash mismatch in fixed-output derivation '/nix/store/zhx1rfqs5gaigv5h28fwbrm5whhwbgqb-opencode-desktop-1.2.9-bun-deps.tar.gz.drv':
         specified: sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
            got:    sha256-NluoZOsWpt2gdUY69cOnCbmEdve6NoQOTglDDm6GsCM=
error: hash mismatch in fixed-output derivation '/nix/store/86w41zn9b5fc2riak7r5d2d03ar2z9h7-opencode-1.2.9-bun-deps.tar.gz.drv':
         specified: sha256-HGoeaGrrWYIuaI9yEQJNadCUmmsgFYiQW56ginUa1Bk=
            got:    sha256-e1Zio0/ifSbkODcFTGgrueopizTTBWXn5n3vg/Arcw4=
```
