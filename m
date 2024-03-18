From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: update stackage and hackage
Date: Mon, 18 Mar 2024 21:47:15 +0000
Message-ID: <296524.c2005101972@nixpkgs.nixlore.dev>
In-Reply-To: <296524@nixpkgs.nixlore.dev>
References: <296524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296524#issuecomment-2005101972
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And here is the build report everyone:

Let’s try to fix those quickly hackage on master is currently still over a month old and hls is broken on ghc 9.8.

### [haskell-updates build report from hydra](https://hydra.nixos.org/jobset/nixpkgs/haskell-updates)
*evaluation [1805088](https://hydra.nixos.org/eval/1805088) of nixpkgs commit [10c80b9](https://github.com/NixOS/nixpkgs/commits/10c80b993425f377c86c2bb36da9f10b79de6fe2) as of 2024-03-18 18:10 UTC*

🔴 **Branch not mergeable**
  * `mergeable` jobset failed.
  * `maintained` jobset failed.

#### Build summary

 | Platform | Failed ❌ | DependencyFailed ❗ | TimedOut ⌛🚫 | Unfinished ⏳ | Success ✅ |
 | --- | --- | --- | --- | --- | --- |
 | [aarch64-darwin 🍏](https://hydra.nixos.org/eval/1805088?filter=.aarch64-darwin) | 78 | 153 | 2 | 631 | 5477 |
 | [aarch64-linux 📱](https://hydra.nixos.org/eval/1805088?filter=.aarch64-linux) | 38 | 128 | 2 |  | 6228 |
 | [x86_64-darwin 🍎](https://hydra.nixos.org/eval/1805088?filter=.x86_64-darwin) | 70 | 167 | 2 | 640 | 5475 |
 | [x86_64-linux 🐧](https://hydra.nixos.org/eval/1805088?filter=.x86_64-linux) | 32 | 129 | 2 |  | 6269 |
#### Maintained Linux packages with build failure
- [ ] [[📱❌]](https://hydra.nixos.org/build/253353998) [[🐧❌]](https://hydra.nixos.org/build/253348847) [carp](https://hydra.nixos.org/eval/1805088?filter=carp) @jluttine
- [ ] [[📱❌]](https://hydra.nixos.org/build/253365481) [[🐧❌]](https://hydra.nixos.org/build/253351290) [haskellPackages.eventlog2html](https://hydra.nixos.org/eval/1805088?filter=haskellPackages.eventlog2html) @maralorn
- [x] [futhark](https://hydra.nixos.org/eval/1805088?filter=futhark) @athas
  - [[📱❌]](https://hydra.nixos.org/build/253455153) [[🐧❌]](https://hydra.nixos.org/build/253455198) [toplevel](https://hydra.nixos.org/eval/1805088?filter=futhark)
  - [[📱❌]](https://hydra.nixos.org/build/253455321) [[🐧❌]](https://hydra.nixos.org/build/253455306) [haskellPackages](https://hydra.nixos.org/eval/1805088?filter=haskellPackages.futhark)
- [ ] [haskell-ci](https://hydra.nixos.org/eval/1805088?filter=haskell-ci) @sternenseemann
  - [[📱❌]](https://hydra.nixos.org/build/253439630) [[🐧❌]](https://hydra.nixos.org/build/253439652) [toplevel](https://hydra.nixos.org/eval/1805088?filter=haskell-ci)
  - [[📱❌]](https://hydra.nixos.org/build/253439650) [[🐧❌]](https://hydra.nixos.org/build/253439632) [haskellPackages](https://hydra.nixos.org/eval/1805088?filter=haskellPackages.haskell-ci)
- [ ] [[📱❌]](https://hydra.nixos.org/build/253359052) [[🐧❌]](https://hydra.nixos.org/build/253366950) [hedgewars](https://hydra.nixos.org/eval/1805088?filter=hedgewars) @fpletz @kragniz
- [x] [jacinda](https://hydra.nixos.org/eval/1805088?filter=jacinda) @sternenseemann
  - [[📱❌]](https://hydra.nixos.org/build/253345721) [[🐧❌]](https://hydra.nixos.org/build/253357556) [toplevel](https://hydra.nixos.org/eval/1805088?filter=jacinda)
  - [[📱❌]](https://hydra.nixos.org/build/253355521) [[🐧❌]](https://hydra.nixos.org/build/253347209) [haskellPackages](https://hydra.nixos.org/eval/1805088?filter=haskellPackages.jacinda)
- [ ] [pandoc](https://hydra.nixos.org/eval/1805088?filter=pandoc) @maralorn @sternenseemann
  - [[📱❗]](https://hydra.nixos.org/build/253356535) [[🐧❗]](https://hydra.nixos.org/build/253366166) [toplevel](https://hydra.nixos.org/eval/1805088?filter=pandoc)
  - [[📱❌]](https://hydra.nixos.org/build/253360606) [[🐧❌]](https://hydra.nixos.org/build/253349630) [haskellPackages](https://hydra.nixos.org/eval/1805088?filter=haskellPackages.pandoc)
#### Maintained Linux packages with failed dependency
- [x] [cabal-install](https://hydra.nixos.org/eval/1805088?filter=cabal-install) @sternenseemann
  - [[📱✅]](https://hydra.nixos.org/build/253352611) [[🐧✅]](https://hydra.nixos.org/build/253349120) [toplevel](https://hydra.nixos.org/eval/1805088?filter=cabal-install)
  - [[📱✅]](https://hydra.nixos.org/build/253357502) [[🐧✅]](https://hydra.nixos.org/build/253358835) [haskell.packages.ghc8107](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc8107.cabal-install)
  - [[📱✅]](https://hydra.nixos.org/build/253363773) [[🐧✅]](https://hydra.nixos.org/build/253344522) [haskell.packages.ghc902](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc902.cabal-install)
  - [[📱✅]](https://hydra.nixos.org/build/253355304) [[🐧✅]](https://hydra.nixos.org/build/253357767) [haskell.packages.ghc925](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc925.cabal-install)
  - [[📱✅]](https://hydra.nixos.org/build/253344781) [[🐧✅]](https://hydra.nixos.org/build/253351765) [haskell.packages.ghc926](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc926.cabal-install)
  - [[📱✅]](https://hydra.nixos.org/build/253348062) [[🐧✅]](https://hydra.nixos.org/build/253342602) [haskell.packages.ghc927](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc927.cabal-install)
  - [[📱✅]](https://hydra.nixos.org/build/253362898) [[🐧✅]](https://hydra.nixos.org/build/253351641) [haskell.packages.ghc928](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc928.cabal-install)
  - [[📱✅]](https://hydra.nixos.org/build/253344119) [[🐧✅]](https://hydra.nixos.org/build/253365216) [haskell.packages.ghc945](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc945.cabal-install)
  - [[📱✅]](https://hydra.nixos.org/build/253359469) [[🐧✅]](https://hydra.nixos.org/build/253343509) [haskell.packages.ghc946](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc946.cabal-install)
  - [[📱✅]](https://hydra.nixos.org/build/253346422) [[🐧✅]](https://hydra.nixos.org/build/253348669) [haskell.packages.ghc947](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc947.cabal-install)
  - [[📱❗]](https://hydra.nixos.org/build/253354383) [[🐧✅]](https://hydra.nixos.org/build/253360340) [haskell.packages.ghc948](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc948.cabal-install)
  - [[📱❗]](https://hydra.nixos.org/build/253357703) [[🐧✅]](https://hydra.nixos.org/build/253358551) [haskell.packages.ghc963](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc963.cabal-install)
  - [[📱✅]](https://hydra.nixos.org/build/253345743) [[🐧✅]](https://hydra.nixos.org/build/253357383) [haskell.packages.ghc964](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc964.cabal-install)
  - [[📱✅]](https://hydra.nixos.org/build/253342919) [[🐧✅]](https://hydra.nixos.org/build/253349669) [haskellPackages](https://hydra.nixos.org/eval/1805088?filter=haskellPackages.cabal-install)
- [ ] [cabal2nix](https://hydra.nixos.org/eval/1805088?filter=cabal2nix) @sternenseemann
  - [[📱✅]](https://hydra.nixos.org/build/253365452) [[🐧✅]](https://hydra.nixos.org/build/253347041) [toplevel](https://hydra.nixos.org/eval/1805088?filter=cabal2nix)
  - [[📱❗]](https://hydra.nixos.org/build/253356392) [[🐧❗]](https://hydra.nixos.org/build/253358717) [haskell.packages.ghc8107](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc8107.cabal2nix)
  - [[📱❗]](https://hydra.nixos.org/build/253343497) [[🐧❗]](https://hydra.nixos.org/build/253355187) [haskell.packages.ghc902](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc902.cabal2nix)
  - [[📱❗]](https://hydra.nixos.org/build/253358488) [[🐧❗]](https://hydra.nixos.org/build/253352522) [haskell.packages.ghc925](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc925.cabal2nix)
  - [[📱❗]](https://hydra.nixos.org/build/253353641) [[🐧❗]](https://hydra.nixos.org/build/253346527) [haskell.packages.ghc926](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc926.cabal2nix)
  - [[📱❗]](https://hydra.nixos.org/build/253355221) [[🐧❗]](https://hydra.nixos.org/build/253360920) [haskell.packages.ghc927](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc927.cabal2nix)
  - [[📱❗]](https://hydra.nixos.org/build/253343247) [[🐧❗]](https://hydra.nixos.org/build/253343413) [haskell.packages.ghc928](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc928.cabal2nix)
  - [[📱❗]](https://hydra.nixos.org/build/253355283) [[🐧❗]](https://hydra.nixos.org/build/253362988) [haskell.packages.ghc945](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc945.cabal2nix)
  - [[📱❗]](https://hydra.nixos.org/build/253342029) [[🐧❗]](https://hydra.nixos.org/build/253343024) [haskell.packages.ghc946](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc946.cabal2nix)
  - [[📱❗]](https://hydra.nixos.org/build/253355903) [[🐧❗]](https://hydra.nixos.org/build/253357835) [haskell.packages.ghc947](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc947.cabal2nix)
  - [[📱❗]](https://hydra.nixos.org/build/253358490) [[🐧✅]](https://hydra.nixos.org/build/253349380) [haskell.packages.ghc948](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc948.cabal2nix)
  - [[📱❗]](https://hydra.nixos.org/build/253357644) [[🐧✅]](https://hydra.nixos.org/build/253347731) [haskell.packages.ghc963](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc963.cabal2nix)
  - [[📱✅]](https://hydra.nixos.org/build/253361297) [[🐧✅]](https://hydra.nixos.org/build/253351555) [haskell.packages.ghc964](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc964.cabal2nix)
  - [[📱✅]](https://hydra.nixos.org/build/253359991) [[🐧✅]](https://hydra.nixos.org/build/253351138) [haskellPackages](https://hydra.nixos.org/eval/1805088?filter=haskellPackages.cabal2nix)
  -  [[🐧✅]](https://hydra.nixos.org/build/253357226) [pkgsStatic.haskell.packages.native-bignum.ghc948](https://hydra.nixos.org/eval/1805088?filter=pkgsStatic.haskell.packages.native-bignum.ghc948.cabal2nix)
  -  [[🐧✅]](https://hydra.nixos.org/build/253358846) [pkgsStatic.haskellPackages](https://hydra.nixos.org/eval/1805088?filter=pkgsStatic.haskellPackages.cabal2nix)
- [ ] [emanote](https://hydra.nixos.org/eval/1805088?filter=emanote) @srid
  - [[📱❗]](https://hydra.nixos.org/build/253455338) [[🐧❗]](https://hydra.nixos.org/build/253455132) [toplevel](https://hydra.nixos.org/eval/1805088?filter=emanote)
  - [[📱❗]](https://hydra.nixos.org/build/253455225) [[🐧❗]](https://hydra.nixos.org/build/253455149) [haskellPackages](https://hydra.nixos.org/eval/1805088?filter=haskellPackages.emanote)
- [ ] [[📱❗]](https://hydra.nixos.org/build/253367418) [[🐧❗]](https://hydra.nixos.org/build/253346447) [haskellPackages.gcodehs](https://hydra.nixos.org/eval/1805088?filter=haskellPackages.gcodehs) @sorki
- [ ] [ghc](https://hydra.nixos.org/eval/1805088?filter=ghc) @cdepillabout @expipiplus1 @guibou @maralorn @ncfavier @sternenseemann
  - [[📱✅]](https://hydra.nixos.org/build/253357390) [[🐧✅]](https://hydra.nixos.org/build/253355144) [haskellPackages](https://hydra.nixos.org/eval/1805088?filter=haskellPackages.ghc)
  -  [[🐧❗]](https://hydra.nixos.org/build/253342799) [pkgsCross.ghcjs.haskell.packages.ghcHEAD](https://hydra.nixos.org/eval/1805088?filter=pkgsCross.ghcjs.haskell.packages.ghcHEAD.ghc)
  -  [[🐧❗]](https://hydra.nixos.org/build/253346396) [pkgsCross.ghcjs.haskellPackages](https://hydra.nixos.org/eval/1805088?filter=pkgsCross.ghcjs.haskellPackages.ghc)
- [ ] [git-annex](https://hydra.nixos.org/eval/1805088?filter=git-annex) @peti @roosemberth
  - [[📱❗]](https://hydra.nixos.org/build/253455256) [[🐧❗]](https://hydra.nixos.org/build/253455403) [toplevel](https://hydra.nixos.org/eval/1805088?filter=git-annex)
  - [[📱❗]](https://hydra.nixos.org/build/253455144) [[🐧❗]](https://hydra.nixos.org/build/253455234) [haskellPackages](https://hydra.nixos.org/eval/1805088?filter=haskellPackages.git-annex)
- [ ] [gitit](https://hydra.nixos.org/eval/1805088?filter=gitit) @Profpatsch @sternenseemann
  - [[📱❗]](https://hydra.nixos.org/build/253455151) [[🐧❗]](https://hydra.nixos.org/build/253455285) [toplevel](https://hydra.nixos.org/eval/1805088?filter=gitit)
  - [[📱❗]](https://hydra.nixos.org/build/253455111) [[🐧❗]](https://hydra.nixos.org/build/253455397) [haskellPackages](https://hydra.nixos.org/eval/1805088?filter=haskellPackages.gitit)
- [ ] [[📱❗]](https://hydra.nixos.org/build/253356488) [[🐧❗]](https://hydra.nixos.org/build/253346675) [haskellPackages.hakyll](https://hydra.nixos.org/eval/1805088?filter=haskellPackages.hakyll) @erictapen
- [ ] [haskell-language-server](https://hydra.nixos.org/eval/1805088?filter=haskell-language-server) @maralorn
  - [[📱❗]](https://hydra.nixos.org/build/253455137) [[🐧❗]](https://hydra.nixos.org/build/253455115) [toplevel](https://hydra.nixos.org/eval/1805088?filter=haskell-language-server)
  - [[📱❗]](https://hydra.nixos.org/build/253455194) [[🐧❗]](https://hydra.nixos.org/build/253455182) [haskell.packages.ghc925](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc925.haskell-language-server)
  - [[📱❗]](https://hydra.nixos.org/build/253455299) [[🐧❗]](https://hydra.nixos.org/build/253455222) [haskell.packages.ghc926](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc926.haskell-language-server)
  - [[📱❗]](https://hydra.nixos.org/build/253455135) [[🐧❗]](https://hydra.nixos.org/build/253455146) [haskell.packages.ghc927](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc927.haskell-language-server)
  - [[📱❗]](https://hydra.nixos.org/build/253455281) [[🐧❗]](https://hydra.nixos.org/build/253455150) [haskell.packages.ghc928](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc928.haskell-language-server)
  - [[📱❗]](https://hydra.nixos.org/build/253455309) [[🐧❗]](https://hydra.nixos.org/build/253455128) [haskell.packages.ghc945](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc945.haskell-language-server)
  - [[📱❗]](https://hydra.nixos.org/build/253455376) [[🐧❗]](https://hydra.nixos.org/build/253455329) [haskell.packages.ghc946](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc946.haskell-language-server)
  - [[📱❗]](https://hydra.nixos.org/build/253455233) [[🐧❗]](https://hydra.nixos.org/build/253455387) [haskell.packages.ghc947](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc947.haskell-language-server)
  - [[📱❗]](https://hydra.nixos.org/build/253455361) [[🐧❗]](https://hydra.nixos.org/build/253455173) [haskell.packages.ghc948](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc948.haskell-language-server)
  - [[📱❗]](https://hydra.nixos.org/build/253455211) [[🐧❗]](https://hydra.nixos.org/build/253455099) [haskell.packages.ghc963](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc963.haskell-language-server)
  - [[📱❗]](https://hydra.nixos.org/build/253455134) [[🐧❗]](https://hydra.nixos.org/build/253455161) [haskell.packages.ghc964](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc964.haskell-language-server)
  - [[📱❗]](https://hydra.nixos.org/build/253455202) [[🐧❗]](https://hydra.nixos.org/build/253455359) [haskell.packages.ghc981](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc981.haskell-language-server)
  - [[📱❗]](https://hydra.nixos.org/build/253455406) [[🐧❗]](https://hydra.nixos.org/build/253455290) [haskell.packages.ghc982](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc982.haskell-language-server)
  - [[📱❗]](https://hydra.nixos.org/build/253455347) [[🐧❗]](https://hydra.nixos.org/build/253455392) [haskellPackages](https://hydra.nixos.org/eval/1805088?filter=haskellPackages.haskell-language-server)
- [ ] [hlint](https://hydra.nixos.org/eval/1805088?filter=hlint) @maralorn
  - [[📱✅]](https://hydra.nixos.org/build/253360578) [[🐧✅]](https://hydra.nixos.org/build/253361478) [toplevel](https://hydra.nixos.org/eval/1805088?filter=hlint)
  - [[📱❗]](https://hydra.nixos.org/build/253367152) [[🐧❗]](https://hydra.nixos.org/build/253362752) [haskell.packages.ghc925](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc925.hlint)
  - [[📱❗]](https://hydra.nixos.org/build/253359788) [[🐧❗]](https://hydra.nixos.org/build/253364165) [haskell.packages.ghc926](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc926.hlint)
  - [[📱❗]](https://hydra.nixos.org/build/253367794) [[🐧❗]](https://hydra.nixos.org/build/253352013) [haskell.packages.ghc927](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc927.hlint)
  - [[📱❗]](https://hydra.nixos.org/build/253355695) [[🐧❗]](https://hydra.nixos.org/build/253367233) [haskell.packages.ghc928](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc928.hlint)
  - [[📱❗]](https://hydra.nixos.org/build/253356928) [[🐧❗]](https://hydra.nixos.org/build/253367317) [haskell.packages.ghc945](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc945.hlint)
  - [[📱❗]](https://hydra.nixos.org/build/253342741) [[🐧❗]](https://hydra.nixos.org/build/253356981) [haskell.packages.ghc946](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc946.hlint)
  - [[📱❗]](https://hydra.nixos.org/build/253352167) [[🐧❗]](https://hydra.nixos.org/build/253352297) [haskell.packages.ghc947](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc947.hlint)
  - [[📱❗]](https://hydra.nixos.org/build/253355258) [[🐧✅]](https://hydra.nixos.org/build/253347468) [haskell.packages.ghc948](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc948.hlint)
  - [[📱❗]](https://hydra.nixos.org/build/253360846) [[🐧✅]](https://hydra.nixos.org/build/253346395) [haskell.packages.ghc963](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc963.hlint)
  - [[📱✅]](https://hydra.nixos.org/build/253357535) [[🐧✅]](https://hydra.nixos.org/build/253349659) [haskell.packages.ghc964](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc964.hlint)
  - [[📱✅]](https://hydra.nixos.org/build/253350031) [[🐧✅]](https://hydra.nixos.org/build/253362711) [haskellPackages](https://hydra.nixos.org/eval/1805088?filter=haskellPackages.hlint)
- [ ] [language-nix](https://hydra.nixos.org/eval/1805088?filter=language-nix) @sternenseemann
  - [[📱✅]](https://hydra.nixos.org/build/253357222) [[🐧✅]](https://hydra.nixos.org/build/253367385) [haskell.packages.ghc8107](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc8107.language-nix)
  - [[📱✅]](https://hydra.nixos.org/build/253366380) [[🐧✅]](https://hydra.nixos.org/build/253364262) [haskell.packages.ghc902](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc902.language-nix)
  - [[📱✅]](https://hydra.nixos.org/build/253360610) [[🐧✅]](https://hydra.nixos.org/build/253352288) [haskell.packages.ghc925](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc925.language-nix)
  - [[📱✅]](https://hydra.nixos.org/build/253347594) [[🐧✅]](https://hydra.nixos.org/build/253351643) [haskell.packages.ghc926](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc926.language-nix)
  - [[📱✅]](https://hydra.nixos.org/build/253343918) [[🐧✅]](https://hydra.nixos.org/build/253350547) [haskell.packages.ghc927](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc927.language-nix)
  - [[📱✅]](https://hydra.nixos.org/build/253342003) [[🐧✅]](https://hydra.nixos.org/build/253353813) [haskell.packages.ghc928](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc928.language-nix)
  - [[📱✅]](https://hydra.nixos.org/build/253351605) [[🐧✅]](https://hydra.nixos.org/build/253353083) [haskell.packages.ghc945](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc945.language-nix)
  - [[📱✅]](https://hydra.nixos.org/build/253359992) [[🐧✅]](https://hydra.nixos.org/build/253364017) [haskell.packages.ghc946](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc946.language-nix)
  - [[📱✅]](https://hydra.nixos.org/build/253343369) [[🐧✅]](https://hydra.nixos.org/build/253346860) [haskell.packages.ghc947](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc947.language-nix)
  - [[📱❗]](https://hydra.nixos.org/build/253364675) [[🐧✅]](https://hydra.nixos.org/build/253356189) [haskell.packages.ghc948](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc948.language-nix)
  - [[📱❗]](https://hydra.nixos.org/build/253348900) [[🐧✅]](https://hydra.nixos.org/build/253353424) [haskell.packages.ghc963](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc963.language-nix)
  - [[📱✅]](https://hydra.nixos.org/build/253343465) [[🐧✅]](https://hydra.nixos.org/build/253349248) [haskell.packages.ghc964](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc964.language-nix)
  - [[📱✅]](https://hydra.nixos.org/build/253353143) [[🐧✅]](https://hydra.nixos.org/build/253356089) [haskellPackages](https://hydra.nixos.org/eval/1805088?filter=haskellPackages.language-nix)
- [ ] [[📱❗]](https://hydra.nixos.org/build/253346662) [[🐧❗]](https://hydra.nixos.org/build/253362586) [mailctl](https://hydra.nixos.org/eval/1805088?filter=mailctl) @aidalgol
- [ ] [[🐧❗]](https://hydra.nixos.org/build/253455118) [maintained](https://hydra.nixos.org/eval/1805088?filter=maintained) @cdepillabout @expipiplus1 @maralorn @ncfavier @sternenseemann
- [ ] [[🐧❗]](https://hydra.nixos.org/build/253455220) [mergeable](https://hydra.nixos.org/eval/1805088?filter=mergeable) @cdepillabout @expipiplus1 @maralorn @ncfavier @sternenseemann
- [ ] [[🐧❗]](https://hydra.nixos.org/build/253367881) [haskellPackages.mpi-hs-binary](https://hydra.nixos.org/eval/1805088?filter=haskellPackages.mpi-hs-binary) @sheepforce
- [ ] [[🐧❗]](https://hydra.nixos.org/build/253365839) [haskellPackages.mpi-hs-cereal](https://hydra.nixos.org/eval/1805088?filter=haskellPackages.mpi-hs-cereal) @sheepforce
- [ ] [[🐧❗]](https://hydra.nixos.org/build/253342521) [haskellPackages.mpi-hs-store](https://hydra.nixos.org/eval/1805088?filter=haskellPackages.mpi-hs-store) @sheepforce
- [ ] [[📱❗]](https://hydra.nixos.org/build/253350515) [[🐧❗]](https://hydra.nixos.org/build/253363338) [haskellPackages.pandoc-cli](https://hydra.nixos.org/eval/1805088?filter=haskellPackages.pandoc-cli) @maralorn
- [ ] [[📱❗]](https://hydra.nixos.org/build/253348798) [[🐧❗]](https://hydra.nixos.org/build/253345615) [haskellPackages.pandoc-crossref](https://hydra.nixos.org/eval/1805088?filter=haskellPackages.pandoc-crossref) @maralorn
- [ ] [[📱❗]](https://hydra.nixos.org/build/253360885) [[🐧❗]](https://hydra.nixos.org/build/253341802) [haskellPackages.patat](https://hydra.nixos.org/eval/1805088?filter=haskellPackages.patat) @dalpd
- [ ] [pinboard-notes-backup](https://hydra.nixos.org/eval/1805088?filter=pinboard-notes-backup) @bdesham
  - [[📱❗]](https://hydra.nixos.org/build/253357077) [[🐧❗]](https://hydra.nixos.org/build/253355791) [toplevel](https://hydra.nixos.org/eval/1805088?filter=pinboard-notes-backup)
  - [[📱❗]](https://hydra.nixos.org/build/253353538) [[🐧❗]](https://hydra.nixos.org/build/253359988) [haskellPackages](https://hydra.nixos.org/eval/1805088?filter=haskellPackages.pinboard-notes-backup)
- [ ] [[📱❗]](https://hydra.nixos.org/build/253358367) [[🐧❗]](https://hydra.nixos.org/build/253363803) [haskellPackages.snap](https://hydra.nixos.org/eval/1805088?filter=haskellPackages.snap) @maralorn
- [ ] [[📱❗]](https://hydra.nixos.org/build/253353711) [[🐧❗]](https://hydra.nixos.org/build/253365196) [tamarin-prover](https://hydra.nixos.org/eval/1805088?filter=tamarin-prover) @thoughtpolice
- [ ] [weeder](https://hydra.nixos.org/eval/1805088?filter=weeder) @maralorn
  - [[📱✅]](https://hydra.nixos.org/build/253364200) [[🐧✅]](https://hydra.nixos.org/build/253365711) [haskell.packages.ghc8107](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc8107.weeder)
  - [[📱✅]](https://hydra.nixos.org/build/253361754) [[🐧✅]](https://hydra.nixos.org/build/253347987) [haskell.packages.ghc902](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc902.weeder)
  - [[📱✅]](https://hydra.nixos.org/build/253357567) [[🐧✅]](https://hydra.nixos.org/build/253342343) [haskell.packages.ghc925](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc925.weeder)
  - [[📱✅]](https://hydra.nixos.org/build/253366018) [[🐧✅]](https://hydra.nixos.org/build/253342140) [haskell.packages.ghc926](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc926.weeder)
  - [[📱✅]](https://hydra.nixos.org/build/253355140) [[🐧✅]](https://hydra.nixos.org/build/253343746) [haskell.packages.ghc927](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc927.weeder)
  - [[📱✅]](https://hydra.nixos.org/build/253362492) [[🐧✅]](https://hydra.nixos.org/build/253342706) [haskell.packages.ghc928](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc928.weeder)
  - [[📱✅]](https://hydra.nixos.org/build/253455228) [[🐧✅]](https://hydra.nixos.org/build/253455303) [haskell.packages.ghc945](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc945.weeder)
  - [[📱✅]](https://hydra.nixos.org/build/253455180) [[🐧✅]](https://hydra.nixos.org/build/253455208) [haskell.packages.ghc946](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc946.weeder)
  - [[📱✅]](https://hydra.nixos.org/build/253455223) [[🐧✅]](https://hydra.nixos.org/build/253455318) [haskell.packages.ghc947](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc947.weeder)
  - [[📱❗]](https://hydra.nixos.org/build/253455337) [[🐧✅]](https://hydra.nixos.org/build/253455216) [haskell.packages.ghc948](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc948.weeder)
  - [[📱❗]](https://hydra.nixos.org/build/253455191) [[🐧✅]](https://hydra.nixos.org/build/253455251) [haskell.packages.ghc963](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc963.weeder)
  - [[📱✅]](https://hydra.nixos.org/build/253455172) [[🐧✅]](https://hydra.nixos.org/build/253455217) [haskell.packages.ghc964](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc964.weeder)
  - [[📱✅]](https://hydra.nixos.org/build/253455224) [[🐧✅]](https://hydra.nixos.org/build/253455379) [haskellPackages](https://hydra.nixos.org/eval/1805088?filter=haskellPackages.weeder)
#### Maintained Darwin packages with build failure
12 job(s)
- [ ] [[🍏❌]](https://hydra.nixos.org/build/253342801) [[🍎⏳]](https://hydra.nixos.org/build/253365453) [carp](https://hydra.nixos.org/eval/1805088?filter=carp) @jluttine
- [ ] [[🍏❌]](https://hydra.nixos.org/build/253359018) [[🍎❌]](https://hydra.nixos.org/build/253343889) [haskellPackages.eventlog2html](https://hydra.nixos.org/eval/1805088?filter=haskellPackages.eventlog2html) @maralorn
- [ ] [haskell-ci](https://hydra.nixos.org/eval/1805088?filter=haskell-ci) @sternenseemann
  - [[🍏❌]](https://hydra.nixos.org/build/253439637) [[🍎❌]](https://hydra.nixos.org/build/253439641) [toplevel](https://hydra.nixos.org/eval/1805088?filter=haskell-ci)
  - [[🍏❌]](https://hydra.nixos.org/build/253439628) [[🍎❌]](https://hydra.nixos.org/build/253439631) [haskellPackages](https://hydra.nixos.org/eval/1805088?filter=haskellPackages.haskell-ci)
- [ ] [jacinda](https://hydra.nixos.org/eval/1805088?filter=jacinda) @sternenseemann
  - [[🍏❌]](https://hydra.nixos.org/build/253360025) [[🍎⏳]](https://hydra.nixos.org/build/253367880) [toplevel](https://hydra.nixos.org/eval/1805088?filter=jacinda)
  - [[🍏❌]](https://hydra.nixos.org/build/253355184) [[🍎❌]](https://hydra.nixos.org/build/253363120) [haskellPackages](https://hydra.nixos.org/eval/1805088?filter=haskellPackages.jacinda)
- [ ] [pandoc](https://hydra.nixos.org/eval/1805088?filter=pandoc) @maralorn @sternenseemann
  - [[🍏❗]](https://hydra.nixos.org/build/253359739) [[🍎❗]](https://hydra.nixos.org/build/253344001) [toplevel](https://hydra.nixos.org/eval/1805088?filter=pandoc)
  - [[🍏❌]](https://hydra.nixos.org/build/253361641) [[🍎❌]](https://hydra.nixos.org/build/253345803) [haskellPackages](https://hydra.nixos.org/eval/1805088?filter=haskellPackages.pandoc)
- [ ] [[🍏✅]](https://hydra.nixos.org/build/253359782) [[🍎❌]](https://hydra.nixos.org/build/253366130) [haskellPackages.postgresql-simple](https://hydra.nixos.org/eval/1805088?filter=haskellPackages.postgresql-simple) @maralorn

#### Maintained Darwin packages with failed dependency
156 job(s)
- [ ] [cabal2nix](https://hydra.nixos.org/eval/1805088?filter=cabal2nix) @sternenseemann
  - [[🍏✅]](https://hydra.nixos.org/build/253346813) [[🍎✅]](https://hydra.nixos.org/build/253362175) [toplevel](https://hydra.nixos.org/eval/1805088?filter=cabal2nix)
  - [[🍏❗]](https://hydra.nixos.org/build/253367786) [[🍎❗]](https://hydra.nixos.org/build/253351278) [haskell.packages.ghc8107](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc8107.cabal2nix)
  - [[🍏❗]](https://hydra.nixos.org/build/253355302) [[🍎❗]](https://hydra.nixos.org/build/253353139) [haskell.packages.ghc902](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc902.cabal2nix)
  - [[🍏❗]](https://hydra.nixos.org/build/253362671) [[🍎❗]](https://hydra.nixos.org/build/253358818) [haskell.packages.ghc925](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc925.cabal2nix)
  - [[🍏❗]](https://hydra.nixos.org/build/253358845) [[🍎❗]](https://hydra.nixos.org/build/253356764) [haskell.packages.ghc926](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc926.cabal2nix)
  - [[🍏❗]](https://hydra.nixos.org/build/253351476) [[🍎❗]](https://hydra.nixos.org/build/253354071) [haskell.packages.ghc927](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc927.cabal2nix)
  - [[🍏❗]](https://hydra.nixos.org/build/253341804) [[🍎❗]](https://hydra.nixos.org/build/253343128) [haskell.packages.ghc928](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc928.cabal2nix)
  - [[🍏❗]](https://hydra.nixos.org/build/253356443) [[🍎❗]](https://hydra.nixos.org/build/253367848) [haskell.packages.ghc945](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc945.cabal2nix)
  - [[🍏❗]](https://hydra.nixos.org/build/253347674) [[🍎❗]](https://hydra.nixos.org/build/253350905) [haskell.packages.ghc946](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc946.cabal2nix)
  - [[🍏❗]](https://hydra.nixos.org/build/253344441) [[🍎❗]](https://hydra.nixos.org/build/253346825) [haskell.packages.ghc947](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc947.cabal2nix)
  - [[🍏✅]](https://hydra.nixos.org/build/253359424) [[🍎✅]](https://hydra.nixos.org/build/253348430) [haskell.packages.ghc948](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc948.cabal2nix)
  - [[🍏✅]](https://hydra.nixos.org/build/253363437) [[🍎✅]](https://hydra.nixos.org/build/253353525) [haskell.packages.ghc963](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc963.cabal2nix)
  - [[🍏✅]](https://hydra.nixos.org/build/253346963) [[🍎✅]](https://hydra.nixos.org/build/253355486) [haskell.packages.ghc964](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc964.cabal2nix)
  - [[🍏✅]](https://hydra.nixos.org/build/253342071) [[🍎✅]](https://hydra.nixos.org/build/253364400) [haskellPackages](https://hydra.nixos.org/eval/1805088?filter=haskellPackages.cabal2nix)
- [ ] [emanote](https://hydra.nixos.org/eval/1805088?filter=emanote) @srid
  - [[🍏❗]](https://hydra.nixos.org/build/253455328) [toplevel](https://hydra.nixos.org/eval/1805088?filter=emanote)
  - [[🍏❗]](https://hydra.nixos.org/build/253455138) [haskellPackages](https://hydra.nixos.org/eval/1805088?filter=haskellPackages.emanote)
- [ ] [funcmp](https://hydra.nixos.org/eval/1805088?filter=funcmp) @peti
  - [[🍏✅]](https://hydra.nixos.org/build/252734680) [[🍎✅]](https://hydra.nixos.org/build/252738998) [haskell.packages.ghc8107](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc8107.funcmp)
  - [[🍏✅]](https://hydra.nixos.org/build/252716948) [[🍎✅]](https://hydra.nixos.org/build/252721615) [haskell.packages.ghc902](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc902.funcmp)
  - [[🍏✅]](https://hydra.nixos.org/build/252717263) [[🍎✅]](https://hydra.nixos.org/build/252727495) [haskell.packages.ghc925](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc925.funcmp)
  - [[🍏✅]](https://hydra.nixos.org/build/252737753) [[🍎✅]](https://hydra.nixos.org/build/252712244) [haskell.packages.ghc926](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc926.funcmp)
  - [[🍏✅]](https://hydra.nixos.org/build/252718131) [[🍎✅]](https://hydra.nixos.org/build/252739991) [haskell.packages.ghc927](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc927.funcmp)
  - [[🍏✅]](https://hydra.nixos.org/build/252723816) [[🍎✅]](https://hydra.nixos.org/build/252727206) [haskell.packages.ghc928](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc928.funcmp)
  - [[🍏✅]](https://hydra.nixos.org/build/252730208) [[🍎✅]](https://hydra.nixos.org/build/252728172) [haskell.packages.ghc945](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc945.funcmp)
  - [[🍏✅]](https://hydra.nixos.org/build/252722037) [[🍎✅]](https://hydra.nixos.org/build/252724523) [haskell.packages.ghc946](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc946.funcmp)
  - [[🍏✅]](https://hydra.nixos.org/build/252724469) [[🍎✅]](https://hydra.nixos.org/build/252712552) [haskell.packages.ghc947](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc947.funcmp)
  - [[🍏✅]](https://hydra.nixos.org/build/252729383) [[🍎✅]](https://hydra.nixos.org/build/252737671) [haskell.packages.ghc948](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc948.funcmp)
  - [[🍏✅]](https://hydra.nixos.org/build/253351082) [[🍎✅]](https://hydra.nixos.org/build/253344625) [haskell.packages.ghc963](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc963.funcmp)
  - [[🍏✅]](https://hydra.nixos.org/build/253353818) [[🍎✅]](https://hydra.nixos.org/build/253362154) [haskell.packages.ghc964](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc964.funcmp)
  - [[🍏❗]](https://hydra.nixos.org/build/253360645) [[🍎❗]](https://hydra.nixos.org/build/253355105) [haskell.packages.ghc981](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc981.funcmp)
  - [[🍏❗]](https://hydra.nixos.org/build/253366350) [[🍎❗]](https://hydra.nixos.org/build/253341778) [haskell.packages.ghc982](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc982.funcmp)
  - [[🍏✅]](https://hydra.nixos.org/build/253343723) [[🍎✅]](https://hydra.nixos.org/build/253356165) [haskellPackages](https://hydra.nixos.org/eval/1805088?filter=haskellPackages.funcmp)
- [ ] [[🍏❗]](https://hydra.nixos.org/build/253347764) [[🍎❗]](https://hydra.nixos.org/build/253345465) [haskellPackages.gcodehs](https://hydra.nixos.org/eval/1805088?filter=haskellPackages.gcodehs) @sorki
- [ ] [ghc](https://hydra.nixos.org/eval/1805088?filter=ghc) @cdepillabout @expipiplus1 @guibou @maralorn @ncfavier @sternenseemann
  - [[🍏✅]](https://hydra.nixos.org/build/253356679) [[🍎✅]](https://hydra.nixos.org/build/253350532) [haskellPackages](https://hydra.nixos.org/eval/1805088?filter=haskellPackages.ghc)
  - [[🍏❗]](https://hydra.nixos.org/build/253367616) [[🍎❗]](https://hydra.nixos.org/build/253358671) [pkgsCross.ghcjs.haskell.packages.ghcHEAD](https://hydra.nixos.org/eval/1805088?filter=pkgsCross.ghcjs.haskell.packages.ghcHEAD.ghc)
  - [[🍏❗]](https://hydra.nixos.org/build/253362629) [[🍎❗]](https://hydra.nixos.org/build/253347662) [pkgsCross.ghcjs.haskellPackages](https://hydra.nixos.org/eval/1805088?filter=pkgsCross.ghcjs.haskellPackages.ghc)
- [ ] [ghc98](https://hydra.nixos.org/eval/1805088?filter=ghc98) @cdepillabout @expipiplus1 @guibou @maralorn @ncfavier @sternenseemann
  - [[🍏❗]](https://hydra.nixos.org/build/253361768) [[🍎❗]](https://hydra.nixos.org/build/253354450) [haskell.compiler](https://hydra.nixos.org/eval/1805088?filter=haskell.compiler.ghc98)
  - [[🍏❗]](https://hydra.nixos.org/build/253367761) [[🍎❗]](https://hydra.nixos.org/build/253365050) [haskell.compiler.native-bignum](https://hydra.nixos.org/eval/1805088?filter=haskell.compiler.native-bignum.ghc98)
- [ ] [ghc981](https://hydra.nixos.org/eval/1805088?filter=ghc981) @cdepillabout @expipiplus1 @guibou @maralorn @ncfavier @sternenseemann
  - [[🍏❗]](https://hydra.nixos.org/build/253344982) [[🍎❗]](https://hydra.nixos.org/build/253367359) [haskell.compiler](https://hydra.nixos.org/eval/1805088?filter=haskell.compiler.ghc981)
  - [[🍏❗]](https://hydra.nixos.org/build/253355055) [[🍎❗]](https://hydra.nixos.org/build/253365620) [haskell.compiler.native-bignum](https://hydra.nixos.org/eval/1805088?filter=haskell.compiler.native-bignum.ghc981)
- [ ] [ghc982](https://hydra.nixos.org/eval/1805088?filter=ghc982) @cdepillabout @expipiplus1 @guibou @maralorn @ncfavier @sternenseemann
  - [[🍏❗]](https://hydra.nixos.org/build/253361436) [[🍎❗]](https://hydra.nixos.org/build/253348246) [haskell.compiler](https://hydra.nixos.org/eval/1805088?filter=haskell.compiler.ghc982)
  - [[🍏❗]](https://hydra.nixos.org/build/253351093) [[🍎❗]](https://hydra.nixos.org/build/253352118) [haskell.compiler.native-bignum](https://hydra.nixos.org/eval/1805088?filter=haskell.compiler.native-bignum.ghc982)
- [ ] [ghcHEAD](https://hydra.nixos.org/eval/1805088?filter=ghcHEAD) @cdepillabout @expipiplus1 @guibou @maralorn @ncfavier @sternenseemann
  - [[🍏❗]](https://hydra.nixos.org/build/253354233) [[🍎❗]](https://hydra.nixos.org/build/253350464) [haskell.compiler](https://hydra.nixos.org/eval/1805088?filter=haskell.compiler.ghcHEAD)
  - [[🍏❗]](https://hydra.nixos.org/build/253352595) [[🍎❗]](https://hydra.nixos.org/build/253365240) [haskell.compiler.native-bignum](https://hydra.nixos.org/eval/1805088?filter=haskell.compiler.native-bignum.ghcHEAD)
- [ ] [git-annex](https://hydra.nixos.org/eval/1805088?filter=git-annex) @peti @roosemberth
  - [[🍏❗]](https://hydra.nixos.org/build/253455356) [[🍎❗]](https://hydra.nixos.org/build/253455141) [toplevel](https://hydra.nixos.org/eval/1805088?filter=git-annex)
  - [[🍏❗]](https://hydra.nixos.org/build/253455339) [[🍎❗]](https://hydra.nixos.org/build/253455187) [haskellPackages](https://hydra.nixos.org/eval/1805088?filter=haskellPackages.git-annex)
- [ ] [gitit](https://hydra.nixos.org/eval/1805088?filter=gitit) @Profpatsch @sternenseemann
  - [[🍏❗]](https://hydra.nixos.org/build/253455393) [[🍎❗]](https://hydra.nixos.org/build/253455380) [toplevel](https://hydra.nixos.org/eval/1805088?filter=gitit)
  - [[🍏❗]](https://hydra.nixos.org/build/253455177) [[🍎❗]](https://hydra.nixos.org/build/253455398) [haskellPackages](https://hydra.nixos.org/eval/1805088?filter=haskellPackages.gitit)
- [ ] [[🍏❗]](https://hydra.nixos.org/build/253367495) [[🍎❗]](https://hydra.nixos.org/build/253345176) [haskellPackages.hakyll](https://hydra.nixos.org/eval/1805088?filter=haskellPackages.hakyll) @erictapen
- [ ] [haskell-language-server](https://hydra.nixos.org/eval/1805088?filter=haskell-language-server) @maralorn
  - [[🍏❗]](https://hydra.nixos.org/build/253455267) [[🍎❗]](https://hydra.nixos.org/build/253455122) [toplevel](https://hydra.nixos.org/eval/1805088?filter=haskell-language-server)
  - [[🍏❗]](https://hydra.nixos.org/build/253455287) [[🍎❗]](https://hydra.nixos.org/build/253455203) [haskell.packages.ghc925](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc925.haskell-language-server)
  - [[🍏❗]](https://hydra.nixos.org/build/253455157) [[🍎❗]](https://hydra.nixos.org/build/253455323) [haskell.packages.ghc926](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc926.haskell-language-server)
  - [[🍏❗]](https://hydra.nixos.org/build/253455331) [[🍎❗]](https://hydra.nixos.org/build/253455100) [haskell.packages.ghc927](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc927.haskell-language-server)
  - [[🍏❗]](https://hydra.nixos.org/build/253455236) [[🍎❗]](https://hydra.nixos.org/build/253455336) [haskell.packages.ghc928](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc928.haskell-language-server)
  - [[🍏❗]](https://hydra.nixos.org/build/253455127) [[🍎❗]](https://hydra.nixos.org/build/253455324) [haskell.packages.ghc945](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc945.haskell-language-server)
  - [[🍏❗]](https://hydra.nixos.org/build/253455351) [[🍎❗]](https://hydra.nixos.org/build/253455176) [haskell.packages.ghc946](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc946.haskell-language-server)
  - [[🍏❗]](https://hydra.nixos.org/build/253455396) [[🍎❗]](https://hydra.nixos.org/build/253455250) [haskell.packages.ghc947](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc947.haskell-language-server)
  - [[🍏❗]](https://hydra.nixos.org/build/253455272) [[🍎❗]](https://hydra.nixos.org/build/253455123) [haskell.packages.ghc948](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc948.haskell-language-server)
  - [[🍏❗]](https://hydra.nixos.org/build/253455365) [[🍎❗]](https://hydra.nixos.org/build/253455273) [haskell.packages.ghc963](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc963.haskell-language-server)
  - [[🍏❗]](https://hydra.nixos.org/build/253455181) [[🍎❗]](https://hydra.nixos.org/build/253455362) [haskell.packages.ghc964](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc964.haskell-language-server)
  - [[🍏❗]](https://hydra.nixos.org/build/253455401) [[🍎❗]](https://hydra.nixos.org/build/253455260) [haskell.packages.ghc981](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc981.haskell-language-server)
  - [[🍏❗]](https://hydra.nixos.org/build/253455383) [[🍎❗]](https://hydra.nixos.org/build/253455154) [haskell.packages.ghc982](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc982.haskell-language-server)
  - [[🍏❗]](https://hydra.nixos.org/build/253455159) [[🍎❗]](https://hydra.nixos.org/build/253455382) [haskellPackages](https://hydra.nixos.org/eval/1805088?filter=haskellPackages.haskell-language-server)
- [ ] [hlint](https://hydra.nixos.org/eval/1805088?filter=hlint) @maralorn
  - [[🍏✅]](https://hydra.nixos.org/build/253361698) [[🍎✅]](https://hydra.nixos.org/build/253348475) [toplevel](https://hydra.nixos.org/eval/1805088?filter=hlint)
  - [[🍏❗]](https://hydra.nixos.org/build/253352403) [[🍎❗]](https://hydra.nixos.org/build/253364538) [haskell.packages.ghc925](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc925.hlint)
  - [[🍏❗]](https://hydra.nixos.org/build/253349658) [[🍎❗]](https://hydra.nixos.org/build/253366608) [haskell.packages.ghc926](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc926.hlint)
  - [[🍏❗]](https://hydra.nixos.org/build/253352257) [[🍎❗]](https://hydra.nixos.org/build/253346765) [haskell.packages.ghc927](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc927.hlint)
  - [[🍏❗]](https://hydra.nixos.org/build/253355505) [[🍎❗]](https://hydra.nixos.org/build/253349614) [haskell.packages.ghc928](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc928.hlint)
  - [[🍏❗]](https://hydra.nixos.org/build/253346603) [[🍎❗]](https://hydra.nixos.org/build/253364579) [haskell.packages.ghc945](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc945.hlint)
  - [[🍏❗]](https://hydra.nixos.org/build/253345503) [[🍎❗]](https://hydra.nixos.org/build/253344936) [haskell.packages.ghc946](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc946.hlint)
  - [[🍏❗]](https://hydra.nixos.org/build/253358698) [[🍎❗]](https://hydra.nixos.org/build/253358640) [haskell.packages.ghc947](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc947.hlint)
  - [[🍏✅]](https://hydra.nixos.org/build/253346956) [[🍎✅]](https://hydra.nixos.org/build/253357829) [haskell.packages.ghc948](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc948.hlint)
  - [[🍏✅]](https://hydra.nixos.org/build/253350968) [[🍎✅]](https://hydra.nixos.org/build/253352520) [haskell.packages.ghc963](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc963.hlint)
  - [[🍏✅]](https://hydra.nixos.org/build/253344300) [[🍎✅]](https://hydra.nixos.org/build/253357834) [haskell.packages.ghc964](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc964.hlint)
  - [[🍏✅]](https://hydra.nixos.org/build/253361087) [[🍎✅]](https://hydra.nixos.org/build/253346606) [haskellPackages](https://hydra.nixos.org/eval/1805088?filter=haskellPackages.hlint)
- [ ] [hsdns](https://hydra.nixos.org/eval/1805088?filter=hsdns) @peti
  - [[🍏✅]](https://hydra.nixos.org/build/252723577) [[🍎✅]](https://hydra.nixos.org/build/252724046) [haskell.packages.ghc8107](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc8107.hsdns)
  - [[🍏✅]](https://hydra.nixos.org/build/252724669) [[🍎✅]](https://hydra.nixos.org/build/252717673) [haskell.packages.ghc902](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc902.hsdns)
  - [[🍏✅]](https://hydra.nixos.org/build/252737795) [[🍎✅]](https://hydra.nixos.org/build/252710683) [haskell.packages.ghc925](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc925.hsdns)
  - [[🍏✅]](https://hydra.nixos.org/build/252714277) [[🍎✅]](https://hydra.nixos.org/build/252733659) [haskell.packages.ghc926](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc926.hsdns)
  - [[🍏✅]](https://hydra.nixos.org/build/252726611) [[🍎✅]](https://hydra.nixos.org/build/252738796) [haskell.packages.ghc927](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc927.hsdns)
  - [[🍏✅]](https://hydra.nixos.org/build/252727138) [[🍎✅]](https://hydra.nixos.org/build/252723807) [haskell.packages.ghc928](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc928.hsdns)
  - [[🍏✅]](https://hydra.nixos.org/build/252715109) [[🍎✅]](https://hydra.nixos.org/build/252716111) [haskell.packages.ghc945](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc945.hsdns)
  - [[🍏✅]](https://hydra.nixos.org/build/252723962) [[🍎✅]](https://hydra.nixos.org/build/252721024) [haskell.packages.ghc946](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc946.hsdns)
  - [[🍏✅]](https://hydra.nixos.org/build/252717034) [[🍎✅]](https://hydra.nixos.org/build/252738280) [haskell.packages.ghc947](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc947.hsdns)
  - [[🍏✅]](https://hydra.nixos.org/build/252731575) [[🍎✅]](https://hydra.nixos.org/build/252729354) [haskell.packages.ghc948](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc948.hsdns)
  - [[🍏✅]](https://hydra.nixos.org/build/253342296) [[🍎✅]](https://hydra.nixos.org/build/253353367) [haskell.packages.ghc963](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc963.hsdns)
  - [[🍏✅]](https://hydra.nixos.org/build/253349333) [[🍎✅]](https://hydra.nixos.org/build/253346371) [haskell.packages.ghc964](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc964.hsdns)
  - [[🍏❗]](https://hydra.nixos.org/build/253350597) [[🍎❗]](https://hydra.nixos.org/build/253361412) [haskell.packages.ghc981](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc981.hsdns)
  - [[🍏❗]](https://hydra.nixos.org/build/253364128) [[🍎❗]](https://hydra.nixos.org/build/253357176) [haskell.packages.ghc982](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc982.hsdns)
  - [[🍏✅]](https://hydra.nixos.org/build/253359966) [[🍎✅]](https://hydra.nixos.org/build/253365645) [haskellPackages](https://hydra.nixos.org/eval/1805088?filter=haskellPackages.hsdns)
- [ ] [jailbreak-cabal](https://hydra.nixos.org/eval/1805088?filter=jailbreak-cabal) @sternenseemann
  - [[🍏✅]](https://hydra.nixos.org/build/252712851) [[🍎✅]](https://hydra.nixos.org/build/252732813) [haskell.packages.ghc8107](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc8107.jailbreak-cabal)
  - [[🍏✅]](https://hydra.nixos.org/build/252737364) [[🍎✅]](https://hydra.nixos.org/build/252737978) [haskell.packages.ghc902](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc902.jailbreak-cabal)
  - [[🍏✅]](https://hydra.nixos.org/build/252739270) [[🍎✅]](https://hydra.nixos.org/build/252726826) [haskell.packages.ghc925](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc925.jailbreak-cabal)
  - [[🍏✅]](https://hydra.nixos.org/build/252713112) [[🍎✅]](https://hydra.nixos.org/build/252711225) [haskell.packages.ghc926](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc926.jailbreak-cabal)
  - [[🍏✅]](https://hydra.nixos.org/build/252717756) [[🍎✅]](https://hydra.nixos.org/build/252720976) [haskell.packages.ghc927](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc927.jailbreak-cabal)
  - [[🍏✅]](https://hydra.nixos.org/build/252716651) [[🍎✅]](https://hydra.nixos.org/build/252726767) [haskell.packages.ghc928](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc928.jailbreak-cabal)
  - [[🍏✅]](https://hydra.nixos.org/build/252711091) [[🍎✅]](https://hydra.nixos.org/build/252739393) [haskell.packages.ghc945](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc945.jailbreak-cabal)
  - [[🍏✅]](https://hydra.nixos.org/build/252736689) [[🍎✅]](https://hydra.nixos.org/build/252734954) [haskell.packages.ghc946](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc946.jailbreak-cabal)
  - [[🍏✅]](https://hydra.nixos.org/build/252737000) [[🍎✅]](https://hydra.nixos.org/build/252739079) [haskell.packages.ghc947](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc947.jailbreak-cabal)
  - [[🍏✅]](https://hydra.nixos.org/build/252718988) [[🍎✅]](https://hydra.nixos.org/build/252711041) [haskell.packages.ghc948](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc948.jailbreak-cabal)
  - [[🍏✅]](https://hydra.nixos.org/build/253363924) [[🍎✅]](https://hydra.nixos.org/build/253363963) [haskell.packages.ghc963](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc963.jailbreak-cabal)
  - [[🍏✅]](https://hydra.nixos.org/build/253354482) [[🍎✅]](https://hydra.nixos.org/build/253349012) [haskell.packages.ghc964](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc964.jailbreak-cabal)
  - [[🍏❗]](https://hydra.nixos.org/build/253354034) [[🍎❗]](https://hydra.nixos.org/build/253367938) [haskell.packages.ghc981](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc981.jailbreak-cabal)
  - [[🍏❗]](https://hydra.nixos.org/build/253342446) [[🍎❗]](https://hydra.nixos.org/build/253363781) [haskell.packages.ghc982](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc982.jailbreak-cabal)
  - [[🍏✅]](https://hydra.nixos.org/build/253359391) [[🍎✅]](https://hydra.nixos.org/build/253346763) [haskellPackages](https://hydra.nixos.org/eval/1805088?filter=haskellPackages.jailbreak-cabal)
- [ ] [[🍏❗]](https://hydra.nixos.org/build/253357287) [[🍎❗]](https://hydra.nixos.org/build/253348813) [mailctl](https://hydra.nixos.org/eval/1805088?filter=mailctl) @aidalgol
- [ ] [nix-paths](https://hydra.nixos.org/eval/1805088?filter=nix-paths) @peti
  - [[🍏✅]](https://hydra.nixos.org/build/253278724) [[🍎✅]](https://hydra.nixos.org/build/253278606) [haskell.packages.ghc8107](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc8107.nix-paths)
  - [[🍏✅]](https://hydra.nixos.org/build/253278651) [[🍎✅]](https://hydra.nixos.org/build/253278709) [haskell.packages.ghc902](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc902.nix-paths)
  - [[🍏✅]](https://hydra.nixos.org/build/253278678) [[🍎✅]](https://hydra.nixos.org/build/253278713) [haskell.packages.ghc925](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc925.nix-paths)
  - [[🍏✅]](https://hydra.nixos.org/build/253278663) [[🍎✅]](https://hydra.nixos.org/build/253278664) [haskell.packages.ghc926](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc926.nix-paths)
  - [[🍏✅]](https://hydra.nixos.org/build/253278734) [[🍎✅]](https://hydra.nixos.org/build/253278701) [haskell.packages.ghc927](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc927.nix-paths)
  - [[🍏✅]](https://hydra.nixos.org/build/253278595) [[🍎✅]](https://hydra.nixos.org/build/253278708) [haskell.packages.ghc928](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc928.nix-paths)
  - [[🍏✅]](https://hydra.nixos.org/build/253278599) [[🍎✅]](https://hydra.nixos.org/build/253278632) [haskell.packages.ghc945](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc945.nix-paths)
  - [[🍏✅]](https://hydra.nixos.org/build/253278741) [[🍎✅]](https://hydra.nixos.org/build/253278607) [haskell.packages.ghc946](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc946.nix-paths)
  - [[🍏✅]](https://hydra.nixos.org/build/253278624) [[🍎✅]](https://hydra.nixos.org/build/253278749) [haskell.packages.ghc947](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc947.nix-paths)
  - [[🍏✅]](https://hydra.nixos.org/build/253278745) [[🍎✅]](https://hydra.nixos.org/build/253278657) [haskell.packages.ghc948](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc948.nix-paths)
  - [[🍏✅]](https://hydra.nixos.org/build/253363033) [[🍎✅]](https://hydra.nixos.org/build/253357873) [haskell.packages.ghc963](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc963.nix-paths)
  - [[🍏✅]](https://hydra.nixos.org/build/253354545) [[🍎✅]](https://hydra.nixos.org/build/253348482) [haskell.packages.ghc964](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc964.nix-paths)
  - [[🍏❗]](https://hydra.nixos.org/build/253352686) [[🍎❗]](https://hydra.nixos.org/build/253354474) [haskell.packages.ghc981](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc981.nix-paths)
  - [[🍏❗]](https://hydra.nixos.org/build/253355701) [[🍎❗]](https://hydra.nixos.org/build/253354792) [haskell.packages.ghc982](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc982.nix-paths)
  - [[🍏✅]](https://hydra.nixos.org/build/253356975) [[🍎✅]](https://hydra.nixos.org/build/253342074) [haskellPackages](https://hydra.nixos.org/eval/1805088?filter=haskellPackages.nix-paths)
- [ ] [[🍏❗]](https://hydra.nixos.org/build/253365957) [[🍎❗]](https://hydra.nixos.org/build/253346411) [haskellPackages.pandoc-cli](https://hydra.nixos.org/eval/1805088?filter=haskellPackages.pandoc-cli) @maralorn
- [ ] [[🍏❗]](https://hydra.nixos.org/build/253344195) [[🍎❗]](https://hydra.nixos.org/build/253344456) [haskellPackages.pandoc-crossref](https://hydra.nixos.org/eval/1805088?filter=haskellPackages.pandoc-crossref) @maralorn
- [ ] [[🍏❗]](https://hydra.nixos.org/build/253361750) [[🍎❗]](https://hydra.nixos.org/build/253349892) [haskellPackages.patat](https://hydra.nixos.org/eval/1805088?filter=haskellPackages.patat) @dalpd
- [ ] [pinboard-notes-backup](https://hydra.nixos.org/eval/1805088?filter=pinboard-notes-backup) @bdesham
  - [[🍏❗]](https://hydra.nixos.org/build/253367779) [[🍎❗]](https://hydra.nixos.org/build/253346954) [toplevel](https://hydra.nixos.org/eval/1805088?filter=pinboard-notes-backup)
  - [[🍏❗]](https://hydra.nixos.org/build/253342699) [[🍎❗]](https://hydra.nixos.org/build/253350897) [haskellPackages](https://hydra.nixos.org/eval/1805088?filter=haskellPackages.pinboard-notes-backup)
- [ ] [[🍏❗]](https://hydra.nixos.org/build/253362581) [[🍎❗]](https://hydra.nixos.org/build/253360348) [haskellPackages.snap](https://hydra.nixos.org/eval/1805088?filter=haskellPackages.snap) @maralorn
- [ ] [weeder](https://hydra.nixos.org/eval/1805088?filter=weeder) @maralorn
  - [[🍏✅]](https://hydra.nixos.org/build/253358081) [[🍎⏳]](https://hydra.nixos.org/build/253363300) [haskell.packages.ghc8107](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc8107.weeder)
  - [[🍏❗]](https://hydra.nixos.org/build/253365982) [[🍎✅]](https://hydra.nixos.org/build/253355091) [haskell.packages.ghc902](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc902.weeder)
  - [[🍏⏳]](https://hydra.nixos.org/build/253364477) [[🍎✅]](https://hydra.nixos.org/build/253342952) [haskell.packages.ghc925](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc925.weeder)
  - [[🍏✅]](https://hydra.nixos.org/build/253353716) [[🍎✅]](https://hydra.nixos.org/build/253346319) [haskell.packages.ghc926](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc926.weeder)
  - [[🍏✅]](https://hydra.nixos.org/build/253343390) [[🍎✅]](https://hydra.nixos.org/build/253360621) [haskell.packages.ghc927](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc927.weeder)
  - [[🍏✅]](https://hydra.nixos.org/build/253357750) [[🍎✅]](https://hydra.nixos.org/build/253350165) [haskell.packages.ghc928](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc928.weeder)
  - [[🍏⏳]](https://hydra.nixos.org/build/253455332) [[🍎⏳]](https://hydra.nixos.org/build/253455292) [haskell.packages.ghc945](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc945.weeder)
  - [[🍏⏳]](https://hydra.nixos.org/build/253455259) [[🍎⏳]](https://hydra.nixos.org/build/253455269) [haskell.packages.ghc946](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc946.weeder)
  - [[🍏⏳]](https://hydra.nixos.org/build/253455207) [[🍎⏳]](https://hydra.nixos.org/build/253455314) [haskell.packages.ghc947](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc947.weeder)
  - [[🍏⏳]](https://hydra.nixos.org/build/253455170) [[🍎⏳]](https://hydra.nixos.org/build/253455390) [haskell.packages.ghc948](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc948.weeder)
  - [[🍏⏳]](https://hydra.nixos.org/build/253455346) [[🍎⏳]](https://hydra.nixos.org/build/253455218) [haskell.packages.ghc963](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc963.weeder)
  - [[🍏⏳]](https://hydra.nixos.org/build/253455305) [[🍎⏳]](https://hydra.nixos.org/build/253455378) [haskell.packages.ghc964](https://hydra.nixos.org/eval/1805088?filter=haskell.packages.ghc964.weeder)
  - [[🍏⏳]](https://hydra.nixos.org/build/253455374) [[🍎⏳]](https://hydra.nixos.org/build/253455327) [haskellPackages](https://hydra.nixos.org/eval/1805088?filter=haskellPackages.weeder)
