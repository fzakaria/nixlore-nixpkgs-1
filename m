From: "mpscholten" <mpscholten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: Stackage LTS 22 -> 23; ghc: 9.6.6 -> 9.8.4
Date: Fri, 07 Mar 2025 22:48:14 +0000
Message-ID: <371032.c2707654410@nixpkgs.nixlore.dev>
In-Reply-To: <371032@nixpkgs.nixlore.dev>
References: <371032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371032#issuecomment-2707654410
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann thanks! Makes sense, let's get this done soon then :) I just saw that https://github.com/cdepillabout/nix-haskell-updates-status was fixed (it was broken a while ago). From there it looks like we are close and only a few maintained failing packages are left 👍 

I'll provide fixes for my packages today. ihp-hsx has been fixed already on hackage, so the next hackage bump will fix the build. Fix for push-notify-apn is coming in a few minutes on hackage.

Here's an overview of failing packages:

- [x]  binrep @raehik
- [x]  blucontrol @jumper149 (https://github.com/NixOS/nixpkgs/pull/388510)
- [x]  cabal-install (looks like there was a recent update, so this might be fixed already)
- [x]  candid @nomeata
- [x]  espial @dalpd
- [x]  haskell-ci (https://github.com/NixOS/nixpkgs/pull/388510)
- [x] ihp-hsx: build fixed via 1.4.1 on hackage. should work after next hackage update
- [ ] large-records @alexfmpe
- [ ] mvc-updates @Gabriella439
- [ ] nix-output-monitor @maralorn 
- [x] patat @dalpd (https://github.com/jaspervdj/patat/pull/183)
- [x] push-notify-apn: fixed via 0.4.0.3
- [ ] streamly @maralorn 
- [ ] taskwarrior @maralorn 
- [x] update-nix-fetchgit (https://github.com/NixOS/nixpkgs/pull/387909)
- [x] yaya-hedgehog @sellout 
- [x] zre @sorki (https://github.com/NixOS/nixpkgs/pull/388510)
- [ ] cabal2nix
- [x] elm-format (https://github.com/NixOS/nixpkgs/pull/388064)
- [x] haskell-language-server
- [ ] hlint
- [ ] oama @aidalgol
- [ ] proto3-suite @alexfmpe
- [x] tamarin-prover (https://github.com/NixOS/nixpkgs/pull/387911)
- [x] yaya-unsafe @sellout
