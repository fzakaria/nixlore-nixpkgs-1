From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcsx2: 1.7.5318 -> 1.7.5474
Date: Mon, 22 Jan 2024 16:38:28 +0000
Message-ID: <280740.c1904384813@nixpkgs.nixlore.dev>
In-Reply-To: <280740@nixpkgs.nixlore.dev>
References: <280740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280740#issuecomment-1904384813
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This causes a build failure for me:

```
nix build nixpkgs/nixos-unstable#pcsx2
error: hash mismatch in fixed-output derivation '/nix/store/smc3qg8kgbcgfnds4bf2sng4kx0lkkcc-source.drv':
         specified: sha256-5ZCXw6PEQ6Ed6kEP27m9O0U79uVGEFR/vwee6/dZBD8=
            got:    sha256-9Zorm+rTXZwiBeFf0OfhAJuP4ebT/HnIx9F6H+pxj8M=
```

Did upstream re-tag?

PS: This does cause no problems for me, but other users mentioned it in a chat.
