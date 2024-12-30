From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/47] haskellPackages: update stackage and hackage
Date: Mon, 30 Dec 2024 12:44:37 +0000
Message-ID: <369373.c2565439139@nixpkgs.nixlore.dev>
In-Reply-To: <369373@nixpkgs.nixlore.dev>
References: <369373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369373#issuecomment-2565439139
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### [haskell-updates build report from hydra](https://hydra.nixos.org/jobset/nixpkgs/haskell-updates)
*evaluation [1810766](https://hydra.nixos.org/eval/1810766) of nixpkgs commit [0936177](https://github.com/NixOS/nixpkgs/commits/0936177ef72a5b10aa7b0047da13697f1af21ef2) as of 2024-12-30 12:08 UTC*

🟢 **Ready to merge** (if there are no [evaluation errors](https://hydra.nixos.org/jobset/nixpkgs/haskell-updates))

#### Build summary

 | Platform | Failed ❌ | DependencyFailed ❗ | Unfinished ⏳ | Success ✅ |
 | --- | --- | --- | --- | --- |
 | [x86_64-linux 🐧](https://hydra.nixos.org/eval/1810766?filter=.x86_64-linux) | 25 | 19 | 1 | 6710 |
#### Maintained Linux packages with build failure
- [ ] [[🐧❌]](https://hydra.nixos.org/build/283238525) [echidna](https://hydra.nixos.org/eval/1810766?filter=echidna) @arcz @hellwolf
- [ ] [jailbreak-cabal](https://hydra.nixos.org/eval/1810766?filter=jailbreak-cabal) @sternenseemann
  - [[🐧✅]](https://hydra.nixos.org/build/282175623) [haskell.packages.ghc8107](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc8107.jailbreak-cabal)
  - [[🐧✅]](https://hydra.nixos.org/build/282178649) [haskell.packages.ghc902](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc902.jailbreak-cabal)
  - [[🐧✅]](https://hydra.nixos.org/build/283202356) [haskell.packages.ghc9101](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc9101.jailbreak-cabal)
  - [[🐧❌]](https://hydra.nixos.org/build/283200263) [haskell.packages.ghc9121](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc9121.jailbreak-cabal)
  - [[🐧✅]](https://hydra.nixos.org/build/282175137) [haskell.packages.ghc925](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc925.jailbreak-cabal)
  - [[🐧✅]](https://hydra.nixos.org/build/282175067) [haskell.packages.ghc926](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc926.jailbreak-cabal)
  - [[🐧✅]](https://hydra.nixos.org/build/282177087) [haskell.packages.ghc927](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc927.jailbreak-cabal)
  - [[🐧✅]](https://hydra.nixos.org/build/282180194) [haskell.packages.ghc928](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc928.jailbreak-cabal)
  - [[🐧✅]](https://hydra.nixos.org/build/282181063) [haskell.packages.ghc947](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc947.jailbreak-cabal)
  - [[🐧✅]](https://hydra.nixos.org/build/282176209) [haskell.packages.ghc948](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc948.jailbreak-cabal)
  - [[🐧✅]](https://hydra.nixos.org/build/283209313) [haskell.packages.ghc963](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc963.jailbreak-cabal)
  - [[🐧✅]](https://hydra.nixos.org/build/283206117) [haskell.packages.ghc964](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc964.jailbreak-cabal)
  - [[🐧✅]](https://hydra.nixos.org/build/283201901) [haskell.packages.ghc965](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc965.jailbreak-cabal)
  - [[🐧✅]](https://hydra.nixos.org/build/283202084) [haskell.packages.ghc966](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc966.jailbreak-cabal)
  - [[🐧✅]](https://hydra.nixos.org/build/283211830) [haskell.packages.ghc981](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc981.jailbreak-cabal)
  - [[🐧✅]](https://hydra.nixos.org/build/283198072) [haskell.packages.ghc982](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc982.jailbreak-cabal)
  - [[🐧✅]](https://hydra.nixos.org/build/283197924) [haskell.packages.ghc983](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc983.jailbreak-cabal)
  - [[🐧✅]](https://hydra.nixos.org/build/283201962) [haskell.packages.ghc984](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc984.jailbreak-cabal)
  - [[🐧✅]](https://hydra.nixos.org/build/283201371) [haskellPackages](https://hydra.nixos.org/eval/1810766?filter=haskellPackages.jailbreak-cabal)
#### Maintained Linux packages with failed dependency
- [ ] [cabal-install](https://hydra.nixos.org/eval/1810766?filter=cabal-install) @sternenseemann
  - [[🐧✅]](https://hydra.nixos.org/build/283202337) [toplevel](https://hydra.nixos.org/eval/1810766?filter=cabal-install)
  - [[🐧❗]](https://hydra.nixos.org/build/283238555) [haskell.packages.ghc9121](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc9121.cabal-install)
  - [[🐧✅]](https://hydra.nixos.org/build/283207545) [haskell.packages.ghc963](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc963.cabal-install)
  - [[🐧✅]](https://hydra.nixos.org/build/283205139) [haskell.packages.ghc964](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc964.cabal-install)
  - [[🐧✅]](https://hydra.nixos.org/build/283198420) [haskell.packages.ghc965](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc965.cabal-install)
  - [[🐧✅]](https://hydra.nixos.org/build/283208190) [haskell.packages.ghc966](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc966.cabal-install)
  - [[🐧✅]](https://hydra.nixos.org/build/283208375) [haskell.packages.ghc981](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc981.cabal-install)
  - [[🐧✅]](https://hydra.nixos.org/build/283205754) [haskell.packages.ghc982](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc982.cabal-install)
  - [[🐧✅]](https://hydra.nixos.org/build/283205372) [haskell.packages.ghc983](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc983.cabal-install)
  - [[🐧✅]](https://hydra.nixos.org/build/283207046) [haskell.packages.ghc984](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc984.cabal-install)
  - [[🐧✅]](https://hydra.nixos.org/build/283208754) [haskellPackages](https://hydra.nixos.org/eval/1810766?filter=haskellPackages.cabal-install)
- [ ] [cabal2nix](https://hydra.nixos.org/eval/1810766?filter=cabal2nix) @sternenseemann
  - [[🐧✅]](https://hydra.nixos.org/build/283198107) [toplevel](https://hydra.nixos.org/eval/1810766?filter=cabal2nix)
  - [[🐧✅]](https://hydra.nixos.org/build/283211242) [haskell.packages.ghc8107](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc8107.cabal2nix)
  - [[🐧✅]](https://hydra.nixos.org/build/283199030) [haskell.packages.ghc902](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc902.cabal2nix)
  - [[🐧❗]](https://hydra.nixos.org/build/283238556) [haskell.packages.ghc9121](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc9121.cabal2nix)
  - [[🐧✅]](https://hydra.nixos.org/build/283209822) [haskell.packages.ghc925](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc925.cabal2nix)
  - [[🐧✅]](https://hydra.nixos.org/build/283200157) [haskell.packages.ghc926](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc926.cabal2nix)
  - [[🐧✅]](https://hydra.nixos.org/build/283202970) [haskell.packages.ghc927](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc927.cabal2nix)
  - [[🐧✅]](https://hydra.nixos.org/build/283202135) [haskell.packages.ghc928](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc928.cabal2nix)
  - [[🐧✅]](https://hydra.nixos.org/build/283204546) [haskell.packages.ghc947](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc947.cabal2nix)
  - [[🐧✅]](https://hydra.nixos.org/build/283206851) [haskell.packages.ghc948](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc948.cabal2nix)
  - [[🐧✅]](https://hydra.nixos.org/build/283201135) [haskell.packages.ghc963](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc963.cabal2nix)
  - [[🐧✅]](https://hydra.nixos.org/build/283199960) [haskell.packages.ghc964](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc964.cabal2nix)
  - [[🐧✅]](https://hydra.nixos.org/build/283209062) [haskell.packages.ghc965](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc965.cabal2nix)
  - [[🐧✅]](https://hydra.nixos.org/build/283208346) [haskell.packages.ghc966](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc966.cabal2nix)
  - [[🐧✅]](https://hydra.nixos.org/build/283206884) [haskell.packages.ghc981](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc981.cabal2nix)
  - [[🐧✅]](https://hydra.nixos.org/build/283198431) [haskell.packages.ghc982](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc982.cabal2nix)
  - [[🐧✅]](https://hydra.nixos.org/build/283203759) [haskell.packages.ghc983](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc983.cabal2nix)
  - [[🐧✅]](https://hydra.nixos.org/build/283203954) [haskell.packages.ghc984](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc984.cabal2nix)
  - [[🐧✅]](https://hydra.nixos.org/build/283206547) [haskellPackages](https://hydra.nixos.org/eval/1810766?filter=haskellPackages.cabal2nix)
  - [[🐧✅]](https://hydra.nixos.org/build/283209781) [pkgsStatic.haskell.packages.native-bignum.ghc948](https://hydra.nixos.org/eval/1810766?filter=pkgsStatic.haskell.packages.native-bignum.ghc948.cabal2nix)
  - [[🐧✅]](https://hydra.nixos.org/build/283205503) [pkgsStatic.haskellPackages](https://hydra.nixos.org/eval/1810766?filter=pkgsStatic.haskellPackages.cabal2nix)
- [x] [haskell-language-server](https://hydra.nixos.org/eval/1810766?filter=haskell-language-server) @maralorn
  - [[🐧✅]](https://hydra.nixos.org/build/283198746) [toplevel](https://hydra.nixos.org/eval/1810766?filter=haskell-language-server)
  - [[🐧✅]](https://hydra.nixos.org/build/283201937) [haskell.packages.ghc9101](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc9101.haskell-language-server)
  - [[🐧❗]](https://hydra.nixos.org/build/283238547) [haskell.packages.ghc9121](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc9121.haskell-language-server)
  - [[🐧✅]](https://hydra.nixos.org/build/283201723) [haskell.packages.ghc925](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc925.haskell-language-server)
  - [[🐧✅]](https://hydra.nixos.org/build/283198592) [haskell.packages.ghc926](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc926.haskell-language-server)
  - [[🐧✅]](https://hydra.nixos.org/build/283208742) [haskell.packages.ghc927](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc927.haskell-language-server)
  - [[🐧✅]](https://hydra.nixos.org/build/283201487) [haskell.packages.ghc928](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc928.haskell-language-server)
  - [[🐧✅]](https://hydra.nixos.org/build/283203429) [haskell.packages.ghc947](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc947.haskell-language-server)
  - [[🐧✅]](https://hydra.nixos.org/build/283198948) [haskell.packages.ghc948](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc948.haskell-language-server)
  - [[🐧✅]](https://hydra.nixos.org/build/283204207) [haskell.packages.ghc963](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc963.haskell-language-server)
  - [[🐧✅]](https://hydra.nixos.org/build/283209684) [haskell.packages.ghc964](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc964.haskell-language-server)
  - [[🐧❗]](https://hydra.nixos.org/build/283203025) [haskell.packages.ghc965](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc965.haskell-language-server)
  - [[🐧✅]](https://hydra.nixos.org/build/283204956) [haskell.packages.ghc966](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc966.haskell-language-server)
  - [[🐧✅]](https://hydra.nixos.org/build/283208222) [haskell.packages.ghc981](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc981.haskell-language-server)
  - [[🐧✅]](https://hydra.nixos.org/build/283206377) [haskell.packages.ghc982](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc982.haskell-language-server)
  - [[🐧✅]](https://hydra.nixos.org/build/283199341) [haskell.packages.ghc983](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc983.haskell-language-server)
  - [[🐧✅]](https://hydra.nixos.org/build/283210036) [haskell.packages.ghc984](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc984.haskell-language-server)
  - [[🐧✅]](https://hydra.nixos.org/build/283209142) [haskellPackages](https://hydra.nixos.org/eval/1810766?filter=haskellPackages.haskell-language-server)
- [ ] [hlint](https://hydra.nixos.org/eval/1810766?filter=hlint) @maralorn
  - [[🐧✅]](https://hydra.nixos.org/build/283207579) [toplevel](https://hydra.nixos.org/eval/1810766?filter=hlint)
  - [[🐧❗]](https://hydra.nixos.org/build/283238526) [haskell.packages.ghc9121](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc9121.hlint)
  - [[🐧✅]](https://hydra.nixos.org/build/283200995) [haskell.packages.ghc925](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc925.hlint)
  - [[🐧✅]](https://hydra.nixos.org/build/283198149) [haskell.packages.ghc926](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc926.hlint)
  - [[🐧✅]](https://hydra.nixos.org/build/283206587) [haskell.packages.ghc927](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc927.hlint)
  - [[🐧✅]](https://hydra.nixos.org/build/283209186) [haskell.packages.ghc928](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc928.hlint)
  - [[🐧✅]](https://hydra.nixos.org/build/283211280) [haskell.packages.ghc947](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc947.hlint)
  - [[🐧✅]](https://hydra.nixos.org/build/283203107) [haskell.packages.ghc948](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc948.hlint)
  - [[🐧✅]](https://hydra.nixos.org/build/283203650) [haskell.packages.ghc963](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc963.hlint)
  - [[🐧✅]](https://hydra.nixos.org/build/283211067) [haskell.packages.ghc964](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc964.hlint)
  - [[🐧✅]](https://hydra.nixos.org/build/283203120) [haskell.packages.ghc965](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc965.hlint)
  - [[🐧✅]](https://hydra.nixos.org/build/283200674) [haskell.packages.ghc966](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc966.hlint)
  - [[🐧✅]](https://hydra.nixos.org/build/283197794) [haskellPackages](https://hydra.nixos.org/eval/1810766?filter=haskellPackages.hlint)
- [ ] [language-nix](https://hydra.nixos.org/eval/1810766?filter=language-nix) @sternenseemann
  - [[🐧✅]](https://hydra.nixos.org/build/283209122) [haskell.packages.ghc8107](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc8107.language-nix)
  - [[🐧✅]](https://hydra.nixos.org/build/283206119) [haskell.packages.ghc902](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc902.language-nix)
  - [[🐧❗]](https://hydra.nixos.org/build/283238552) [haskell.packages.ghc9121](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc9121.language-nix)
  - [[🐧✅]](https://hydra.nixos.org/build/283204161) [haskell.packages.ghc925](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc925.language-nix)
  - [[🐧✅]](https://hydra.nixos.org/build/283202031) [haskell.packages.ghc926](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc926.language-nix)
  - [[🐧✅]](https://hydra.nixos.org/build/283199147) [haskell.packages.ghc927](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc927.language-nix)
  - [[🐧✅]](https://hydra.nixos.org/build/283203327) [haskell.packages.ghc928](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc928.language-nix)
  - [[🐧✅]](https://hydra.nixos.org/build/283209897) [haskell.packages.ghc947](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc947.language-nix)
  - [[🐧✅]](https://hydra.nixos.org/build/283208422) [haskell.packages.ghc948](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc948.language-nix)
  - [[🐧✅]](https://hydra.nixos.org/build/283201802) [haskell.packages.ghc963](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc963.language-nix)
  - [[🐧✅]](https://hydra.nixos.org/build/283208371) [haskell.packages.ghc964](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc964.language-nix)
  - [[🐧✅]](https://hydra.nixos.org/build/283208413) [haskell.packages.ghc965](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc965.language-nix)
  - [[🐧✅]](https://hydra.nixos.org/build/283201173) [haskell.packages.ghc966](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc966.language-nix)
  - [[🐧✅]](https://hydra.nixos.org/build/283206191) [haskell.packages.ghc981](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc981.language-nix)
  - [[🐧✅]](https://hydra.nixos.org/build/283206262) [haskell.packages.ghc982](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc982.language-nix)
  - [[🐧✅]](https://hydra.nixos.org/build/283210626) [haskell.packages.ghc983](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc983.language-nix)
  - [[🐧✅]](https://hydra.nixos.org/build/283198917) [haskell.packages.ghc984](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc984.language-nix)
  - [[🐧✅]](https://hydra.nixos.org/build/283203559) [haskellPackages](https://hydra.nixos.org/eval/1810766?filter=haskellPackages.language-nix)
- [ ] [weeder](https://hydra.nixos.org/eval/1810766?filter=weeder) @maralorn
  - [[🐧✅]](https://hydra.nixos.org/build/283208220) [haskell.packages.ghc8107](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc8107.weeder)
  - [[🐧✅]](https://hydra.nixos.org/build/283200661) [haskell.packages.ghc902](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc902.weeder)
  - [[🐧❗]](https://hydra.nixos.org/build/283238562) [haskell.packages.ghc9121](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc9121.weeder)
  - [[🐧✅]](https://hydra.nixos.org/build/283209047) [haskell.packages.ghc925](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc925.weeder)
  - [[🐧✅]](https://hydra.nixos.org/build/283208583) [haskell.packages.ghc926](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc926.weeder)
  - [[🐧✅]](https://hydra.nixos.org/build/283201425) [haskell.packages.ghc927](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc927.weeder)
  - [[🐧✅]](https://hydra.nixos.org/build/283210313) [haskell.packages.ghc928](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc928.weeder)
  - [[🐧✅]](https://hydra.nixos.org/build/283201911) [haskell.packages.ghc947](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc947.weeder)
  - [[🐧✅]](https://hydra.nixos.org/build/283209094) [haskell.packages.ghc948](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc948.weeder)
  - [[🐧✅]](https://hydra.nixos.org/build/283206882) [haskell.packages.ghc963](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc963.weeder)
  - [[🐧✅]](https://hydra.nixos.org/build/283201283) [haskell.packages.ghc964](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc964.weeder)
  - [[🐧✅]](https://hydra.nixos.org/build/283204046) [haskell.packages.ghc965](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc965.weeder)
  - [[🐧✅]](https://hydra.nixos.org/build/283203801) [haskell.packages.ghc966](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc966.weeder)
  - [[🐧✅]](https://hydra.nixos.org/build/283209780) [haskell.packages.ghc981](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc981.weeder)
  - [[🐧✅]](https://hydra.nixos.org/build/283209444) [haskell.packages.ghc982](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc982.weeder)
  - [[🐧✅]](https://hydra.nixos.org/build/283204280) [haskell.packages.ghc983](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc983.weeder)
  - [[🐧✅]](https://hydra.nixos.org/build/283203623) [haskell.packages.ghc984](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc984.weeder)
  - [[🐧✅]](https://hydra.nixos.org/build/283200125) [haskellPackages](https://hydra.nixos.org/eval/1810766?filter=haskellPackages.weeder)
#### Unmaintained packages with build failure
45 job(s)
- [ ] [hashable](https://hydra.nixos.org/eval/1810766?filter=hashable)  ⤴️ 2885 | 8932
  - [[🐧✅]](https://hydra.nixos.org/build/283208606) [haskell.packages.ghc8107](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc8107.hashable)
  - [[🐧✅]](https://hydra.nixos.org/build/283206807) [haskell.packages.ghc902](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc902.hashable)
  - [[🐧❌]](https://hydra.nixos.org/build/283238538) [haskell.packages.ghc9121](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc9121.hashable)
  - [[🐧✅]](https://hydra.nixos.org/build/283207845) [haskell.packages.ghc925](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc925.hashable)
  - [[🐧✅]](https://hydra.nixos.org/build/283200216) [haskell.packages.ghc926](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc926.hashable)
  - [[🐧✅]](https://hydra.nixos.org/build/283198642) [haskell.packages.ghc927](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc927.hashable)
  - [[🐧✅]](https://hydra.nixos.org/build/283206284) [haskell.packages.ghc928](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc928.hashable)
  - [[🐧✅]](https://hydra.nixos.org/build/283206907) [haskell.packages.ghc947](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc947.hashable)
  - [[🐧✅]](https://hydra.nixos.org/build/283208339) [haskell.packages.ghc948](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc948.hashable)
  - [[🐧✅]](https://hydra.nixos.org/build/283203697) [haskell.packages.ghc963](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc963.hashable)
  - [[🐧✅]](https://hydra.nixos.org/build/283200640) [haskell.packages.ghc964](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc964.hashable)
  - [[🐧✅]](https://hydra.nixos.org/build/283211304) [haskell.packages.ghc965](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc965.hashable)
  - [[🐧✅]](https://hydra.nixos.org/build/283202457) [haskell.packages.ghc966](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc966.hashable)
  - [[🐧✅]](https://hydra.nixos.org/build/283205679) [haskell.packages.ghc981](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc981.hashable)
  - [[🐧✅]](https://hydra.nixos.org/build/283209051) [haskell.packages.ghc982](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc982.hashable)
  - [[🐧✅]](https://hydra.nixos.org/build/283200234) [haskell.packages.ghc983](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc983.hashable)
  - [[🐧✅]](https://hydra.nixos.org/build/283204511) [haskell.packages.ghc984](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc984.hashable)
  - [[🐧✅]](https://hydra.nixos.org/build/283209029) [haskellPackages](https://hydra.nixos.org/eval/1810766?filter=haskellPackages.hashable)
- [ ] [ghc-source-gen](https://hydra.nixos.org/eval/1810766?filter=ghc-source-gen)  ⤴️ 2 | 5
  - [[🐧❌]](https://hydra.nixos.org/build/283204594) [haskell.packages.ghc8107](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc8107.ghc-source-gen)
  - [[🐧✅]](https://hydra.nixos.org/build/283205950) [haskell.packages.ghc902](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc902.ghc-source-gen)
  - [[🐧✅]](https://hydra.nixos.org/build/283198110) [haskell.packages.ghc928](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc928.ghc-source-gen)
  - [[🐧✅]](https://hydra.nixos.org/build/283203664) [haskellPackages](https://hydra.nixos.org/eval/1810766?filter=haskellPackages.ghc-source-gen)
- [ ] [[🐧❌]](https://hydra.nixos.org/build/283202756) [haskellPackages.libxml-sax](https://hydra.nixos.org/eval/1810766?filter=haskellPackages.libxml-sax)  ⤴️ 0 | 21
- [ ] [[🐧❌]](https://hydra.nixos.org/build/283199022) [haskellPackages.hsc3](https://hydra.nixos.org/eval/1810766?filter=haskellPackages.hsc3)  ⤴️ 0 | 18
- [ ] [[🐧❌]](https://hydra.nixos.org/build/283204506) [haskellPackages.libtorch-ffi](https://hydra.nixos.org/eval/1810766?filter=haskellPackages.libtorch-ffi)  ⤴️ 0 | 2
- [ ] [[🐧❌]](https://hydra.nixos.org/build/283198687) [haskellPackages.lawful-conversions](https://hydra.nixos.org/eval/1810766?filter=haskellPackages.lawful-conversions)  ⤴️ 0 | 1
- [ ] [[🐧❌]](https://hydra.nixos.org/build/283207128) [haskellPackages.debruijn](https://hydra.nixos.org/eval/1810766?filter=haskellPackages.debruijn)
- [ ] [[🐧❌]](https://hydra.nixos.org/build/283210219) [haskellPackages.debruijn-safe](https://hydra.nixos.org/eval/1810766?filter=haskellPackages.debruijn-safe)
- [ ] [[🐧❌]](https://hydra.nixos.org/build/283207785) [haskellPackages.deep-map](https://hydra.nixos.org/eval/1810766?filter=haskellPackages.deep-map)
- [ ] [[🐧❌]](https://hydra.nixos.org/build/283208805) [haskellPackages.effectful-zoo](https://hydra.nixos.org/eval/1810766?filter=haskellPackages.effectful-zoo)
- [ ] [[🐧❌]](https://hydra.nixos.org/build/283198807) [haskellPackages.gi-nm](https://hydra.nixos.org/eval/1810766?filter=haskellPackages.gi-nm)
- [ ] [[🐧❌]](https://hydra.nixos.org/build/283199528) [haskellPackages.hsftp](https://hydra.nixos.org/eval/1810766?filter=haskellPackages.hsftp)
- [ ] [[🐧❌]](https://hydra.nixos.org/build/283201046) [haskellPackages.htree](https://hydra.nixos.org/eval/1810766?filter=haskellPackages.htree)
- [ ] [[🐧❌]](https://hydra.nixos.org/build/283199466) [haskellPackages.libremidi](https://hydra.nixos.org/eval/1810766?filter=haskellPackages.libremidi)
- [ ] [[🐧❌]](https://hydra.nixos.org/build/283207362) [haskellPackages.nspace](https://hydra.nixos.org/eval/1810766?filter=haskellPackages.nspace)
- [ ] [[🐧❌]](https://hydra.nixos.org/build/283200069) [haskellPackages.pfile](https://hydra.nixos.org/eval/1810766?filter=haskellPackages.pfile)
- [ ] [[🐧❌]](https://hydra.nixos.org/build/283202281) [haskellPackages.pg-query](https://hydra.nixos.org/eval/1810766?filter=haskellPackages.pg-query)
- [ ] [[🐧❌]](https://hydra.nixos.org/build/283210417) [haskellPackages.provide](https://hydra.nixos.org/eval/1810766?filter=haskellPackages.provide)
- [ ] [[🐧❌]](https://hydra.nixos.org/build/283204600) [haskellPackages.tasty-golden-extra](https://hydra.nixos.org/eval/1810766?filter=haskellPackages.tasty-golden-extra)
- [ ] [[🐧❌]](https://hydra.nixos.org/build/283207451) [haskellPackages.tinyapp](https://hydra.nixos.org/eval/1810766?filter=haskellPackages.tinyapp)
- [ ] [[🐧❌]](https://hydra.nixos.org/build/283205015) [haskellPackages.unbound-generics-unify](https://hydra.nixos.org/eval/1810766?filter=haskellPackages.unbound-generics-unify)
- [ ] [[🐧❌]](https://hydra.nixos.org/build/283201821) [haskellPackages.wled-json](https://hydra.nixos.org/eval/1810766?filter=haskellPackages.wled-json)
- [ ] [[🐧❌]](https://hydra.nixos.org/build/283202526) [haskellPackages.xz](https://hydra.nixos.org/eval/1810766?filter=haskellPackages.xz)

#### Unmaintained packages with failed dependency
192 job(s)
- [ ] [ghc-lib-parser](https://hydra.nixos.org/eval/1810766?filter=ghc-lib-parser)  ⤴️ 19 | 71
  - [[🐧✅]](https://hydra.nixos.org/build/282177083) [haskell.packages.ghc8107](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc8107.ghc-lib-parser)
  - [[🐧✅]](https://hydra.nixos.org/build/282174764) [haskell.packages.ghc902](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc902.ghc-lib-parser)
  - [[🐧❗]](https://hydra.nixos.org/build/283209648) [haskell.packages.ghc9121](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc9121.ghc-lib-parser)
  - [[🐧✅]](https://hydra.nixos.org/build/282180656) [haskell.packages.ghc925](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc925.ghc-lib-parser)
  - [[🐧✅]](https://hydra.nixos.org/build/282174747) [haskell.packages.ghc926](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc926.ghc-lib-parser)
  - [[🐧✅]](https://hydra.nixos.org/build/282179267) [haskell.packages.ghc927](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc927.ghc-lib-parser)
  - [[🐧✅]](https://hydra.nixos.org/build/282179832) [haskell.packages.ghc928](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc928.ghc-lib-parser)
  - [[🐧✅]](https://hydra.nixos.org/build/282180100) [haskell.packages.ghc947](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc947.ghc-lib-parser)
  - [[🐧✅]](https://hydra.nixos.org/build/282178972) [haskell.packages.ghc948](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc948.ghc-lib-parser)
  - [[🐧✅]](https://hydra.nixos.org/build/283211394) [haskell.packages.ghc963](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc963.ghc-lib-parser)
  - [[🐧✅]](https://hydra.nixos.org/build/283211499) [haskell.packages.ghc964](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc964.ghc-lib-parser)
  - [[🐧✅]](https://hydra.nixos.org/build/283205779) [haskell.packages.ghc965](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc965.ghc-lib-parser)
  - [[🐧✅]](https://hydra.nixos.org/build/283203311) [haskell.packages.ghc966](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc966.ghc-lib-parser)
  - [[🐧✅]](https://hydra.nixos.org/build/283202240) [haskell.packages.ghc981](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc981.ghc-lib-parser)
  - [[🐧✅]](https://hydra.nixos.org/build/283201663) [haskell.packages.ghc982](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc982.ghc-lib-parser)
  - [[🐧✅]](https://hydra.nixos.org/build/283204190) [haskell.packages.ghc983](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc983.ghc-lib-parser)
  - [[🐧✅]](https://hydra.nixos.org/build/283201370) [haskell.packages.ghc984](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc984.ghc-lib-parser)
  - [[🐧✅]](https://hydra.nixos.org/build/283210476) [haskellPackages](https://hydra.nixos.org/eval/1810766?filter=haskellPackages.ghc-lib-parser)
- [ ] [ghc-lib-parser-ex](https://hydra.nixos.org/eval/1810766?filter=ghc-lib-parser-ex)  ⤴️ 13 | 44
  - [[🐧✅]](https://hydra.nixos.org/build/283205715) [haskell.packages.ghc8107](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc8107.ghc-lib-parser-ex)
  - [[🐧✅]](https://hydra.nixos.org/build/283200072) [haskell.packages.ghc902](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc902.ghc-lib-parser-ex)
  - [[🐧❗]](https://hydra.nixos.org/build/283238527) [haskell.packages.ghc9121](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc9121.ghc-lib-parser-ex)
  - [[🐧✅]](https://hydra.nixos.org/build/283198736) [haskell.packages.ghc925](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc925.ghc-lib-parser-ex)
  - [[🐧✅]](https://hydra.nixos.org/build/283203527) [haskell.packages.ghc926](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc926.ghc-lib-parser-ex)
  - [[🐧✅]](https://hydra.nixos.org/build/283206983) [haskell.packages.ghc927](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc927.ghc-lib-parser-ex)
  - [[🐧✅]](https://hydra.nixos.org/build/283199052) [haskell.packages.ghc928](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc928.ghc-lib-parser-ex)
  - [[🐧✅]](https://hydra.nixos.org/build/283201782) [haskell.packages.ghc947](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc947.ghc-lib-parser-ex)
  - [[🐧✅]](https://hydra.nixos.org/build/283205871) [haskell.packages.ghc948](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc948.ghc-lib-parser-ex)
  - [[🐧✅]](https://hydra.nixos.org/build/283204128) [haskell.packages.ghc963](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc963.ghc-lib-parser-ex)
  - [[🐧✅]](https://hydra.nixos.org/build/283211203) [haskell.packages.ghc964](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc964.ghc-lib-parser-ex)
  - [[🐧✅]](https://hydra.nixos.org/build/283201913) [haskell.packages.ghc965](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc965.ghc-lib-parser-ex)
  - [[🐧✅]](https://hydra.nixos.org/build/283203359) [haskell.packages.ghc966](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc966.ghc-lib-parser-ex)
  - [[🐧✅]](https://hydra.nixos.org/build/283208345) [haskell.packages.ghc981](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc981.ghc-lib-parser-ex)
  - [[🐧✅]](https://hydra.nixos.org/build/283203744) [haskell.packages.ghc982](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc982.ghc-lib-parser-ex)
  - [[🐧✅]](https://hydra.nixos.org/build/283202211) [haskell.packages.ghc983](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc983.ghc-lib-parser-ex)
  - [[🐧✅]](https://hydra.nixos.org/build/283210610) [haskell.packages.ghc984](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc984.ghc-lib-parser-ex)
  - [[🐧✅]](https://hydra.nixos.org/build/283210746) [haskellPackages](https://hydra.nixos.org/eval/1810766?filter=haskellPackages.ghc-lib-parser-ex)
- [ ] [hpack](https://hydra.nixos.org/eval/1810766?filter=hpack)  ⤴️ 3 | 15
  - [[🐧✅]](https://hydra.nixos.org/build/283204465) [toplevel](https://hydra.nixos.org/eval/1810766?filter=hpack)
  - [[🐧✅]](https://hydra.nixos.org/build/283199273) [haskell.packages.ghc8107](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc8107.hpack)
  - [[🐧✅]](https://hydra.nixos.org/build/283207410) [haskell.packages.ghc902](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc902.hpack)
  - [[🐧❗]](https://hydra.nixos.org/build/283238528) [haskell.packages.ghc9121](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc9121.hpack)
  - [[🐧✅]](https://hydra.nixos.org/build/283209957) [haskell.packages.ghc925](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc925.hpack)
  - [[🐧✅]](https://hydra.nixos.org/build/283199688) [haskell.packages.ghc926](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc926.hpack)
  - [[🐧✅]](https://hydra.nixos.org/build/283205823) [haskell.packages.ghc927](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc927.hpack)
  - [[🐧✅]](https://hydra.nixos.org/build/283204480) [haskell.packages.ghc928](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc928.hpack)
  - [[🐧✅]](https://hydra.nixos.org/build/283202602) [haskell.packages.ghc947](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc947.hpack)
  - [[🐧✅]](https://hydra.nixos.org/build/283200895) [haskell.packages.ghc948](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc948.hpack)
  - [[🐧✅]](https://hydra.nixos.org/build/283205337) [haskell.packages.ghc963](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc963.hpack)
  - [[🐧✅]](https://hydra.nixos.org/build/283198489) [haskell.packages.ghc964](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc964.hpack)
  - [[🐧✅]](https://hydra.nixos.org/build/283208107) [haskell.packages.ghc965](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc965.hpack)
  - [[🐧✅]](https://hydra.nixos.org/build/283198020) [haskell.packages.ghc966](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc966.hpack)
  - [[🐧✅]](https://hydra.nixos.org/build/283204693) [haskell.packages.ghc981](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc981.hpack)
  - [[🐧✅]](https://hydra.nixos.org/build/283205669) [haskell.packages.ghc982](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc982.hpack)
  - [[🐧✅]](https://hydra.nixos.org/build/283198971) [haskell.packages.ghc983](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc983.hpack)
  - [[🐧✅]](https://hydra.nixos.org/build/283202488) [haskell.packages.ghc984](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc984.hpack)
  - [[🐧✅]](https://hydra.nixos.org/build/283202552) [haskellPackages](https://hydra.nixos.org/eval/1810766?filter=haskellPackages.hpack)
- [ ] [hoogle](https://hydra.nixos.org/eval/1810766?filter=hoogle)  ⤴️ 1 | 5
  - [[🐧✅]](https://hydra.nixos.org/build/283198573) [haskell.packages.ghc8107](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc8107.hoogle)
  - [[🐧✅]](https://hydra.nixos.org/build/283207667) [haskell.packages.ghc902](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc902.hoogle)
  - [[🐧✅]](https://hydra.nixos.org/build/283211106) [haskell.packages.ghc9101](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc9101.hoogle)
  - [[🐧❗]](https://hydra.nixos.org/build/283238559) [haskell.packages.ghc9121](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc9121.hoogle)
  - [[🐧✅]](https://hydra.nixos.org/build/283211839) [haskell.packages.ghc925](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc925.hoogle)
  - [[🐧✅]](https://hydra.nixos.org/build/283198198) [haskell.packages.ghc926](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc926.hoogle)
  - [[🐧✅]](https://hydra.nixos.org/build/283209357) [haskell.packages.ghc927](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc927.hoogle)
  - [[🐧✅]](https://hydra.nixos.org/build/283209721) [haskell.packages.ghc928](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc928.hoogle)
  - [[🐧✅]](https://hydra.nixos.org/build/283203044) [haskell.packages.ghc947](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc947.hoogle)
  - [[🐧✅]](https://hydra.nixos.org/build/283209151) [haskell.packages.ghc948](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc948.hoogle)
  - [[🐧✅]](https://hydra.nixos.org/build/283204219) [haskell.packages.ghc963](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc963.hoogle)
  - [[🐧✅]](https://hydra.nixos.org/build/283206542) [haskell.packages.ghc964](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc964.hoogle)
  - [[🐧✅]](https://hydra.nixos.org/build/283209229) [haskell.packages.ghc965](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc965.hoogle)
  - [[🐧✅]](https://hydra.nixos.org/build/283211235) [haskell.packages.ghc966](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc966.hoogle)
  - [[🐧✅]](https://hydra.nixos.org/build/283206880) [haskell.packages.ghc981](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc981.hoogle)
  - [[🐧✅]](https://hydra.nixos.org/build/283202706) [haskell.packages.ghc982](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc982.hoogle)
  - [[🐧✅]](https://hydra.nixos.org/build/283203973) [haskell.packages.ghc983](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc983.hoogle)
  - [[🐧✅]](https://hydra.nixos.org/build/283207573) [haskell.packages.ghc984](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc984.hoogle)
  - [[🐧✅]](https://hydra.nixos.org/build/283203058) [haskellPackages](https://hydra.nixos.org/eval/1810766?filter=haskellPackages.hoogle)
- [ ] [Cabal_3_10_3_0](https://hydra.nixos.org/eval/1810766?filter=Cabal_3_10_3_0)
  - [[🐧✅]](https://hydra.nixos.org/build/282181097) [haskell.packages.ghc8107](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc8107.Cabal_3_10_3_0)
  - [[🐧✅]](https://hydra.nixos.org/build/282176081) [haskell.packages.ghc902](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc902.Cabal_3_10_3_0)
  - [[🐧✅]](https://hydra.nixos.org/build/283198159) [haskell.packages.ghc9101](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc9101.Cabal_3_10_3_0)
  - [[🐧❗]](https://hydra.nixos.org/build/283200282) [haskell.packages.ghc9121](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc9121.Cabal_3_10_3_0)
  - [[🐧✅]](https://hydra.nixos.org/build/282179119) [haskell.packages.ghc925](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc925.Cabal_3_10_3_0)
  - [[🐧✅]](https://hydra.nixos.org/build/282177139) [haskell.packages.ghc926](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc926.Cabal_3_10_3_0)
  - [[🐧✅]](https://hydra.nixos.org/build/282179282) [haskell.packages.ghc927](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc927.Cabal_3_10_3_0)
  - [[🐧✅]](https://hydra.nixos.org/build/282179086) [haskell.packages.ghc928](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc928.Cabal_3_10_3_0)
  - [[🐧✅]](https://hydra.nixos.org/build/282179678) [haskell.packages.ghc947](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc947.Cabal_3_10_3_0)
  - [[🐧✅]](https://hydra.nixos.org/build/282179827) [haskell.packages.ghc948](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc948.Cabal_3_10_3_0)
  - [[🐧✅]](https://hydra.nixos.org/build/283202649) [haskell.packages.ghc963](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc963.Cabal_3_10_3_0)
  - [[🐧✅]](https://hydra.nixos.org/build/283206154) [haskell.packages.ghc964](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc964.Cabal_3_10_3_0)
  - [[🐧✅]](https://hydra.nixos.org/build/283201661) [haskell.packages.ghc965](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc965.Cabal_3_10_3_0)
  - [[🐧✅]](https://hydra.nixos.org/build/283202793) [haskell.packages.ghc966](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc966.Cabal_3_10_3_0)
  - [[🐧✅]](https://hydra.nixos.org/build/283201493) [haskell.packages.ghc981](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc981.Cabal_3_10_3_0)
  - [[🐧✅]](https://hydra.nixos.org/build/283201844) [haskell.packages.ghc982](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc982.Cabal_3_10_3_0)
  - [[🐧✅]](https://hydra.nixos.org/build/283207604) [haskell.packages.ghc983](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc983.Cabal_3_10_3_0)
  - [[🐧✅]](https://hydra.nixos.org/build/283206396) [haskell.packages.ghc984](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc984.Cabal_3_10_3_0)
  - [[🐧✅]](https://hydra.nixos.org/build/283210011) [haskellPackages](https://hydra.nixos.org/eval/1810766?filter=haskellPackages.Cabal_3_10_3_0)
- [ ] [Cabal_3_12_1_0](https://hydra.nixos.org/eval/1810766?filter=Cabal_3_12_1_0)
  - [[🐧✅]](https://hydra.nixos.org/build/282176808) [haskell.packages.ghc8107](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc8107.Cabal_3_12_1_0)
  - [[🐧✅]](https://hydra.nixos.org/build/282179426) [haskell.packages.ghc902](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc902.Cabal_3_12_1_0)
  - [[🐧✅]](https://hydra.nixos.org/build/283202926) [haskell.packages.ghc9101](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc9101.Cabal_3_12_1_0)
  - [[🐧❗]](https://hydra.nixos.org/build/283210331) [haskell.packages.ghc9121](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc9121.Cabal_3_12_1_0)
  - [[🐧✅]](https://hydra.nixos.org/build/282174174) [haskell.packages.ghc925](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc925.Cabal_3_12_1_0)
  - [[🐧✅]](https://hydra.nixos.org/build/282174932) [haskell.packages.ghc926](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc926.Cabal_3_12_1_0)
  - [[🐧✅]](https://hydra.nixos.org/build/282174260) [haskell.packages.ghc927](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc927.Cabal_3_12_1_0)
  - [[🐧✅]](https://hydra.nixos.org/build/282174498) [haskell.packages.ghc928](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc928.Cabal_3_12_1_0)
  - [[🐧✅]](https://hydra.nixos.org/build/282177602) [haskell.packages.ghc947](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc947.Cabal_3_12_1_0)
  - [[🐧✅]](https://hydra.nixos.org/build/282177572) [haskell.packages.ghc948](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc948.Cabal_3_12_1_0)
  - [[🐧✅]](https://hydra.nixos.org/build/283205453) [haskell.packages.ghc963](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc963.Cabal_3_12_1_0)
  - [[🐧✅]](https://hydra.nixos.org/build/283203488) [haskell.packages.ghc964](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc964.Cabal_3_12_1_0)
  - [[🐧✅]](https://hydra.nixos.org/build/283204903) [haskell.packages.ghc965](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc965.Cabal_3_12_1_0)
  - [[🐧✅]](https://hydra.nixos.org/build/283198430) [haskell.packages.ghc966](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc966.Cabal_3_12_1_0)
  - [[🐧✅]](https://hydra.nixos.org/build/283198801) [haskell.packages.ghc981](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc981.Cabal_3_12_1_0)
  - [[🐧✅]](https://hydra.nixos.org/build/283208359) [haskell.packages.ghc982](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc982.Cabal_3_12_1_0)
  - [[🐧✅]](https://hydra.nixos.org/build/283203561) [haskell.packages.ghc983](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc983.Cabal_3_12_1_0)
  - [[🐧✅]](https://hydra.nixos.org/build/283209844) [haskell.packages.ghc984](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc984.Cabal_3_12_1_0)
  - [[🐧✅]](https://hydra.nixos.org/build/283199283) [haskellPackages](https://hydra.nixos.org/eval/1810766?filter=haskellPackages.Cabal_3_12_1_0)
- [ ] [Cabal_3_14_1_0](https://hydra.nixos.org/eval/1810766?filter=Cabal_3_14_1_0)
  - [[🐧✅]](https://hydra.nixos.org/build/283211532) [haskell.packages.ghc8107](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc8107.Cabal_3_14_1_0)
  - [[🐧✅]](https://hydra.nixos.org/build/283203629) [haskell.packages.ghc902](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc902.Cabal_3_14_1_0)
  - [[🐧✅]](https://hydra.nixos.org/build/283201189) [haskell.packages.ghc9101](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc9101.Cabal_3_14_1_0)
  - [[🐧❗]](https://hydra.nixos.org/build/283197856) [haskell.packages.ghc9121](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc9121.Cabal_3_14_1_0)
  - [[🐧✅]](https://hydra.nixos.org/build/283200248) [haskell.packages.ghc925](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc925.Cabal_3_14_1_0)
  - [[🐧✅]](https://hydra.nixos.org/build/283206998) [haskell.packages.ghc926](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc926.Cabal_3_14_1_0)
  - [[🐧✅]](https://hydra.nixos.org/build/283202565) [haskell.packages.ghc927](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc927.Cabal_3_14_1_0)
  - [[🐧✅]](https://hydra.nixos.org/build/283206808) [haskell.packages.ghc928](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc928.Cabal_3_14_1_0)
  - [[🐧✅]](https://hydra.nixos.org/build/283202331) [haskell.packages.ghc947](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc947.Cabal_3_14_1_0)
  - [[🐧✅]](https://hydra.nixos.org/build/283203256) [haskell.packages.ghc948](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc948.Cabal_3_14_1_0)
  - [[🐧✅]](https://hydra.nixos.org/build/283200352) [haskell.packages.ghc963](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc963.Cabal_3_14_1_0)
  - [[🐧✅]](https://hydra.nixos.org/build/283208655) [haskell.packages.ghc964](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc964.Cabal_3_14_1_0)
  - [[🐧✅]](https://hydra.nixos.org/build/283206170) [haskell.packages.ghc965](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc965.Cabal_3_14_1_0)
  - [[🐧✅]](https://hydra.nixos.org/build/283208224) [haskell.packages.ghc966](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc966.Cabal_3_14_1_0)
  - [[🐧✅]](https://hydra.nixos.org/build/283208377) [haskell.packages.ghc981](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc981.Cabal_3_14_1_0)
  - [[🐧✅]](https://hydra.nixos.org/build/283209268) [haskell.packages.ghc982](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc982.Cabal_3_14_1_0)
  - [[🐧✅]](https://hydra.nixos.org/build/283210073) [haskell.packages.ghc983](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc983.Cabal_3_14_1_0)
  - [[🐧✅]](https://hydra.nixos.org/build/283201308) [haskell.packages.ghc984](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc984.Cabal_3_14_1_0)
  - [[🐧✅]](https://hydra.nixos.org/build/283208624) [haskellPackages](https://hydra.nixos.org/eval/1810766?filter=haskellPackages.Cabal_3_14_1_0)
- [ ] [cabal2nix-unstable](https://hydra.nixos.org/eval/1810766?filter=cabal2nix-unstable)
  - [[🐧✅]](https://hydra.nixos.org/build/283204308) [haskell.packages.ghc8107](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc8107.cabal2nix-unstable)
  - [[🐧✅]](https://hydra.nixos.org/build/283204925) [haskell.packages.ghc902](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc902.cabal2nix-unstable)
  - [[🐧❗]](https://hydra.nixos.org/build/283238551) [haskell.packages.ghc9121](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc9121.cabal2nix-unstable)
  - [[🐧✅]](https://hydra.nixos.org/build/283210136) [haskell.packages.ghc925](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc925.cabal2nix-unstable)
  - [[🐧✅]](https://hydra.nixos.org/build/283204042) [haskell.packages.ghc926](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc926.cabal2nix-unstable)
  - [[🐧✅]](https://hydra.nixos.org/build/283206431) [haskell.packages.ghc927](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc927.cabal2nix-unstable)
  - [[🐧✅]](https://hydra.nixos.org/build/283210639) [haskell.packages.ghc928](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc928.cabal2nix-unstable)
  - [[🐧✅]](https://hydra.nixos.org/build/283200198) [haskell.packages.ghc947](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc947.cabal2nix-unstable)
  - [[🐧✅]](https://hydra.nixos.org/build/283201113) [haskell.packages.ghc948](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc948.cabal2nix-unstable)
  - [[🐧✅]](https://hydra.nixos.org/build/283207585) [haskell.packages.ghc963](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc963.cabal2nix-unstable)
  - [[🐧✅]](https://hydra.nixos.org/build/283210870) [haskell.packages.ghc964](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc964.cabal2nix-unstable)
  - [[🐧✅]](https://hydra.nixos.org/build/283204252) [haskell.packages.ghc965](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc965.cabal2nix-unstable)
  - [[🐧✅]](https://hydra.nixos.org/build/283198860) [haskell.packages.ghc966](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc966.cabal2nix-unstable)
  - [[🐧✅]](https://hydra.nixos.org/build/283204234) [haskell.packages.ghc981](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc981.cabal2nix-unstable)
  - [[🐧✅]](https://hydra.nixos.org/build/283200648) [haskell.packages.ghc982](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc982.cabal2nix-unstable)
  - [[🐧✅]](https://hydra.nixos.org/build/283206173) [haskell.packages.ghc983](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc983.cabal2nix-unstable)
  - [[🐧✅]](https://hydra.nixos.org/build/283198215) [haskell.packages.ghc984](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc984.cabal2nix-unstable)
  - [[🐧✅]](https://hydra.nixos.org/build/283206856) [haskellPackages](https://hydra.nixos.org/eval/1810766?filter=haskellPackages.cabal2nix-unstable)
- [ ] [ghc-lib](https://hydra.nixos.org/eval/1810766?filter=ghc-lib)
  - [[🐧✅]](https://hydra.nixos.org/build/282179690) [haskell.packages.ghc8107](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc8107.ghc-lib)
  - [[🐧✅]](https://hydra.nixos.org/build/282174480) [haskell.packages.ghc902](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc902.ghc-lib)
  - [[🐧❗]](https://hydra.nixos.org/build/283202950) [haskell.packages.ghc9121](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc9121.ghc-lib)
  - [[🐧✅]](https://hydra.nixos.org/build/282175927) [haskell.packages.ghc925](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc925.ghc-lib)
  - [[🐧✅]](https://hydra.nixos.org/build/282179189) [haskell.packages.ghc926](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc926.ghc-lib)
  - [[🐧✅]](https://hydra.nixos.org/build/282176985) [haskell.packages.ghc927](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc927.ghc-lib)
  - [[🐧✅]](https://hydra.nixos.org/build/282176352) [haskell.packages.ghc928](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc928.ghc-lib)
  - [[🐧✅]](https://hydra.nixos.org/build/282178653) [haskell.packages.ghc947](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc947.ghc-lib)
  - [[🐧✅]](https://hydra.nixos.org/build/282177318) [haskell.packages.ghc948](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc948.ghc-lib)
  - [[🐧✅]](https://hydra.nixos.org/build/283201413) [haskell.packages.ghc963](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc963.ghc-lib)
  - [[🐧✅]](https://hydra.nixos.org/build/283211566) [haskell.packages.ghc964](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc964.ghc-lib)
  - [[🐧✅]](https://hydra.nixos.org/build/283200150) [haskell.packages.ghc965](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc965.ghc-lib)
  - [[🐧✅]](https://hydra.nixos.org/build/283204881) [haskell.packages.ghc966](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc966.ghc-lib)
  - [[🐧✅]](https://hydra.nixos.org/build/283201292) [haskell.packages.ghc981](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc981.ghc-lib)
  - [[🐧✅]](https://hydra.nixos.org/build/283208698) [haskell.packages.ghc982](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc982.ghc-lib)
  - [[🐧✅]](https://hydra.nixos.org/build/283200872) [haskell.packages.ghc983](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc983.ghc-lib)
  - [[🐧✅]](https://hydra.nixos.org/build/283207678) [haskell.packages.ghc984](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc984.ghc-lib)
  - [[🐧✅]](https://hydra.nixos.org/build/283209598) [haskellPackages](https://hydra.nixos.org/eval/1810766?filter=haskellPackages.ghc-lib)
- [ ] [ghc-tags](https://hydra.nixos.org/eval/1810766?filter=ghc-tags)
  - [[🐧✅]](https://hydra.nixos.org/build/283209249) [haskell.packages.ghc8107](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc8107.ghc-tags)
  - [[🐧✅]](https://hydra.nixos.org/build/283203873) [haskell.packages.ghc902](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc902.ghc-tags)
  - [[🐧❗]](https://hydra.nixos.org/build/283238550) [haskell.packages.ghc9121](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc9121.ghc-tags)
  - [[🐧✅]](https://hydra.nixos.org/build/283202787) [haskell.packages.ghc925](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc925.ghc-tags)
  - [[🐧✅]](https://hydra.nixos.org/build/283209479) [haskell.packages.ghc926](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc926.ghc-tags)
  - [[🐧✅]](https://hydra.nixos.org/build/283201733) [haskell.packages.ghc927](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc927.ghc-tags)
  - [[🐧✅]](https://hydra.nixos.org/build/283201955) [haskell.packages.ghc928](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc928.ghc-tags)
  - [[🐧✅]](https://hydra.nixos.org/build/283211327) [haskell.packages.ghc963](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc963.ghc-tags)
  - [[🐧✅]](https://hydra.nixos.org/build/283203401) [haskell.packages.ghc964](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc964.ghc-tags)
  - [[🐧✅]](https://hydra.nixos.org/build/283210924) [haskell.packages.ghc965](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc965.ghc-tags)
  - [[🐧✅]](https://hydra.nixos.org/build/283208901) [haskell.packages.ghc966](https://hydra.nixos.org/eval/1810766?filter=haskell.packages.ghc966.ghc-tags)
  - [[🐧✅]](https://hydra.nixos.org/build/283203784) [haskellPackages](https://hydra.nixos.org/eval/1810766?filter=haskellPackages.ghc-tags)
- [ ] [[🐧❗]](https://hydra.nixos.org/build/283210207) [haskellPackages.mplayer-spot](https://hydra.nixos.org/eval/1810766?filter=haskellPackages.mplayer-spot)
- [ ] [[🐧❗]](https://hydra.nixos.org/build/283201541) [haskellPackages.tasty-papi](https://hydra.nixos.org/eval/1810766?filter=haskellPackages.tasty-papi)
- [ ] [[🐧❗]](https://hydra.nixos.org/build/283198538) [haskellPackages.xml-types-content](https://hydra.nixos.org/eval/1810766?filter=haskellPackages.xml-types-content)

#### Top 50 broken packages, sorted by number of reverse dependencies
50 job(s)
[gogol-core](https://packdeps.haskellers.com/reverse/gogol-core) ⤴️ 184
[haskell98](https://packdeps.haskellers.com/reverse/haskell98) ⤴️ 152
[failure](https://packdeps.haskellers.com/reverse/failure) ⤴️ 72
[enumerator](https://packdeps.haskellers.com/reverse/enumerator) ⤴️ 56
[connection](https://packdeps.haskellers.com/reverse/connection) ⤴️ 53
[util](https://packdeps.haskellers.com/reverse/util) ⤴️ 49
[derive](https://packdeps.haskellers.com/reverse/derive) ⤴️ 48
[web-routes](https://packdeps.haskellers.com/reverse/web-routes) ⤴️ 43
[accelerate](https://packdeps.haskellers.com/reverse/accelerate) ⤴️ 42
[syb-with-class](https://packdeps.haskellers.com/reverse/syb-with-class) ⤴️ 42
[MonadCatchIO-transformers](https://packdeps.haskellers.com/reverse/MonadCatchIO-transformers) ⤴️ 41
[TypeCompose](https://packdeps.haskellers.com/reverse/TypeCompose) ⤴️ 41
[PrimitiveArray](https://packdeps.haskellers.com/reverse/PrimitiveArray) ⤴️ 35
[crypto-random](https://packdeps.haskellers.com/reverse/crypto-random) ⤴️ 35
[rank1dynamic](https://packdeps.haskellers.com/reverse/rank1dynamic) ⤴️ 33
[dual](https://packdeps.haskellers.com/reverse/dual) ⤴️ 32
[hsp](https://packdeps.haskellers.com/reverse/hsp) ⤴️ 32
[distributed-static](https://packdeps.haskellers.com/reverse/distributed-static) ⤴️ 31
[language-ecmascript](https://packdeps.haskellers.com/reverse/language-ecmascript) ⤴️ 31
[distributed-process](https://packdeps.haskellers.com/reverse/distributed-process) ⤴️ 30
[iteratee](https://packdeps.haskellers.com/reverse/iteratee) ⤴️ 29
[polysemy-time](https://packdeps.haskellers.com/reverse/polysemy-time) ⤴️ 29
[composite-base](https://packdeps.haskellers.com/reverse/composite-base) ⤴️ 28
[polysemy-resume](https://packdeps.haskellers.com/reverse/polysemy-resume) ⤴️ 28
[polysemy-conc](https://packdeps.haskellers.com/reverse/polysemy-conc) ⤴️ 27
[regexpr](https://packdeps.haskellers.com/reverse/regexpr) ⤴️ 27
[crypto-numbers](https://packdeps.haskellers.com/reverse/crypto-numbers) ⤴️ 25
[either-unwrap](https://packdeps.haskellers.com/reverse/either-unwrap) ⤴️ 25
[polysemy-log](https://packdeps.haskellers.com/reverse/polysemy-log) ⤴️ 25
[HList](https://packdeps.haskellers.com/reverse/HList) ⤴️ 24
[web-routes-th](https://packdeps.haskellers.com/reverse/web-routes-th) ⤴️ 24
[Crypto](https://packdeps.haskellers.com/reverse/Crypto) ⤴️ 22
[crypto-pubkey](https://packdeps.haskellers.com/reverse/crypto-pubkey) ⤴️ 22
[haskelldb](https://packdeps.haskellers.com/reverse/haskelldb) ⤴️ 22
[wxdirect](https://packdeps.haskellers.com/reverse/wxdirect) ⤴️ 22
[BiobaseTypes](https://packdeps.haskellers.com/reverse/BiobaseTypes) ⤴️ 21
[alg](https://packdeps.haskellers.com/reverse/alg) ⤴️ 21
[userid](https://packdeps.haskellers.com/reverse/userid) ⤴️ 21
[wxc](https://packdeps.haskellers.com/reverse/wxc) ⤴️ 21
[biocore](https://packdeps.haskellers.com/reverse/biocore) ⤴️ 20
[reform](https://packdeps.haskellers.com/reverse/reform) ⤴️ 20
[wxcore](https://packdeps.haskellers.com/reverse/wxcore) ⤴️ 20
[attoparsec-enumerator](https://packdeps.haskellers.com/reverse/attoparsec-enumerator) ⤴️ 19
[bytestring-show](https://packdeps.haskellers.com/reverse/bytestring-show) ⤴️ 19
[cprng-aes](https://packdeps.haskellers.com/reverse/cprng-aes) ⤴️ 19
[fay](https://packdeps.haskellers.com/reverse/fay) ⤴️ 19
[harp](https://packdeps.haskellers.com/reverse/harp) ⤴️ 19
[hsx2hs](https://packdeps.haskellers.com/reverse/hsx2hs) ⤴️ 19
[incipit](https://packdeps.haskellers.com/reverse/incipit) ⤴️ 19
[ixset](https://packdeps.haskellers.com/reverse/ixset) ⤴️ 19

*⤴️: The number of packages that depend (directly or indirectly) on this package (if any). If two numbers are shown the first (lower) number considers only packages which currently have enabled hydra jobs, i.e. are not marked broken. The second (higher) number considers all packages.*

*Report generated with [maintainers/scripts/haskell/hydra-report.hs](https://github.com/NixOS/nixpkgs/blob/haskell-updates/maintainers/scripts/haskell/hydra-report.hs)*
