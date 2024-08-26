From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antares: 0.7.24 -> 0.7.28
Date: Mon, 26 Aug 2024 19:53:00 +0000
Message-ID: <335924.c2310965351@nixpkgs.nixlore.dev>
In-Reply-To: <335924@nixpkgs.nixlore.dev>
References: <335924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335924#issuecomment-2310965351
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: hash mismatch in fixed-output derivation '/nix/store/psm1j5l9f408k3f96bq8i2jx6qrcb1cm-antares-0.7.28-npm-deps.drv':
         specified: sha256-3EeHLtqcEnWj70N3nlPHfztzmjVbzdb9f/va4GDRckc=
            got:    sha256-ql7sJHym1QsPPtnndHFHCOeSUcYW51/5FevXGf4v/i4=
```

There [is still a hash mismatch](https://github.com/NixOS/nixpkgs/pull/335924/checks?check_run_id=29227116358).
Also, it would have been better if the `fetchpatch` comment included a link to your unmerged https://github.com/antares-sql/antares/pull/853 PR.
Just so it's clear you aren't trying to hide the fact the commit isn't /actually/ part of the repository yet (but rather GitHub's repository network).
