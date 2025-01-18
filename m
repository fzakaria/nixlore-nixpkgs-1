From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: Stackage LTS 22 -> 23; ghc: 9.6.6 -> 9.8.4
Date: Sat, 18 Jan 2025 15:01:54 +0000
Message-ID: <371032.c2599751767@nixpkgs.nixlore.dev>
In-Reply-To: <371032@nixpkgs.nixlore.dev>
References: <371032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371032#issuecomment-2599751767
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@turboMaCk There's no timeline at all, mostly just “merge when ready”. Previous compiler upgrades suggest that it'll be at least another 2 weeks. In the past I've always waited on `elmPackages` or fixed it myself. I can imagine that `elmPackages` just requires some looking into regressions for lower GHC versions which I haven't done yet. If you find the time at some point, I'd be grateful of course.

I guess if need be, we can discuss this again when we know what needs to be done for Elm and the main `haskellPackages` set is closer to being ready.
