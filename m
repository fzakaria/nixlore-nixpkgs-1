From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc13: 13.2.0 -> 13.3.0
Date: Thu, 30 May 2024 08:00:02 +0000
Message-ID: <313489.r2087525898@nixpkgs.nixlore.dev>
In-Reply-To: <313489@nixpkgs.nixlore.dev>
References: <313489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313489#pullrequestreview-2087525898
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

```
error: hash mismatch in fixed-output derivation '/nix/store/m094ajwgzkikf2w82smda5fg0cbfsb2n-gcc-13-darwin-aarch64-support.patch.drv':
         specified: sha256-xekjZDDvbtvdp96axwv3niFigHekgyLOx/PwZMz8JD0=
            got:    sha256-RBTCBXIveGwuQGJLzMW/UexpUZdDgdXprp/G2NHkmQo=
```

With that fixed it builds on aarch64-darwin for me (this change atop nixpkgs master).
