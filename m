From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: update stackage and hackage
Date: Mon, 08 Jul 2024 07:52:14 +0000
Message-ID: <321948.c2213279812@nixpkgs.nixlore.dev>
In-Reply-To: <321948@nixpkgs.nixlore.dev>
References: <321948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321948#issuecomment-2213279812
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hope I have dealt with all (relevant) open pull requests. If not please ping me.

Yet, there is still a bit of breakage to deal with before we merge:

#### Maintained Linux packages with build failure
- [x] [[🐧❌]](https://hydra.nixos.org/build/265271358) [haskellPackages.cpython](https://hydra.nixos.org/eval/1807525?filter=haskellPackages.cpython) @sheepforce
- [x] [[📱❌]](https://hydra.nixos.org/build/265271370) [[🐧❌]](https://hydra.nixos.org/build/265282585) [echidna](https://hydra.nixos.org/eval/1807525?filter=echidna) @arcz @hellwolf
- [ ] [[📱❌]](https://hydra.nixos.org/build/265539085) [[🐧❌]](https://hydra.nixos.org/build/265539186) [koka](https://hydra.nixos.org/eval/1807525?filter=koka) @siraben @sternenseemann
#### Maintained Linux packages with failed dependency
- [x] [[📱❗]](https://hydra.nixos.org/build/265272467) [[🐧❗]](https://hydra.nixos.org/build/265281052) [haskellPackages.cabal-gild](https://hydra.nixos.org/eval/1807525?filter=haskellPackages.cabal-gild) @turion
- [x] [[📱❗]](https://hydra.nixos.org/build/265542378) [[🐧❗]](https://hydra.nixos.org/build/265542381) [haskellPackages.ghcjs-dom-hello](https://hydra.nixos.org/eval/1807525?filter=haskellPackages.ghcjs-dom-hello) @alexfmpe
- [ ] [haskell-ci](https://hydra.nixos.org/eval/1807525?filter=haskell-ci) @sternenseemann
  - [[📱❗]](https://hydra.nixos.org/build/265267103) [[🐧❗]](https://hydra.nixos.org/build/265268318) [toplevel](https://hydra.nixos.org/eval/1807525?filter=haskell-ci)
  - [[📱❗]](https://hydra.nixos.org/build/265289228) [[🐧❗]](https://hydra.nixos.org/build/265287439) [haskellPackages](https://hydra.nixos.org/eval/1807525?filter=haskellPackages.haskell-ci)
- [x] [[📱❗]](https://hydra.nixos.org/build/265542368) [[🐧❗]](https://hydra.nixos.org/build/265542386) [haskellPackages.jsaddle-hello](https://hydra.nixos.org/eval/1807525?filter=haskellPackages.jsaddle-hello) @alexfmpe
- [x] [[📱❗]](https://hydra.nixos.org/build/265542383) [[🐧❗]](https://hydra.nixos.org/build/265542366) [haskellPackages.jsaddle-webkit2gtk](https://hydra.nixos.org/eval/1807525?filter=haskellPackages.jsaddle-webkit2gtk) @alexfmpe
- [x] [[📱❗]](https://hydra.nixos.org/build/265539127) [[🐧❗]](https://hydra.nixos.org/build/265539114) [haskellPackages.orbits](https://hydra.nixos.org/eval/1807525?filter=haskellPackages.orbits) @expipiplus1
- [x] [[📱❗]](https://hydra.nixos.org/build/265542377) [[🐧❗]](https://hydra.nixos.org/build/265542353) [haskellPackages.reflex-dom](https://hydra.nixos.org/eval/1807525?filter=haskellPackages.reflex-dom) @alexfmpe @maralorn
