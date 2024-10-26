From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release 24.05] vencord: 1.10.2 -> 1.10.5
Date: Sat, 26 Oct 2024 10:33:25 +0000
Message-ID: <351216.c2439483335@nixpkgs.nixlore.dev>
In-Reply-To: <351216@nixpkgs.nixlore.dev>
References: <351216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351216#issuecomment-2439483335
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just regenerate the hash for 24.05.

It already uses the correct hash, the hash before 9744efc3b0b81a8a71855869136d40820878662b works fine on `release-24.05`

Setting hash to `lib.fakeHash` returns the current one:

```console
error: hash mismatch in fixed-output derivation '/nix/store/42yp87h55wqhpm8zflv1s44s60d1al50-vencord-pnpm-deps.drv':
         specified: sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
            got:    sha256-bosCE9gBFCcM3Ww6sJmhps/cl4lovXKMieYpkqAMst8=
```
