From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parsec-bin: 150_95 -> 150_97c
Date: Mon, 03 Mar 2025 03:16:01 +0000
Message-ID: <385410.c2693181665@nixpkgs.nixlore.dev>
In-Reply-To: <385410@nixpkgs.nixlore.dev>
References: <385410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385410#issuecomment-2693181665
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 385410`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- parsec-bin

    error: hash mismatch in fixed-output derivation '/nix/store/05gxsvl60snhhkvf0172jp03jp3nbxr6-parsec-linux.deb.drv':
            likely URL: https://web.archive.org/web/20250226223019/https://builds.parsec.app/package/parsec-linux.deb
             specified: sha256-8Wkbo6l1NGBPX2QMJszq+u9nLM96tu7WYRTQq6/CzM8=
                got:    sha256-9F56u+jYj2CClhbnGlLi65FxS1Vq00coxwu7mjVTY1w=
