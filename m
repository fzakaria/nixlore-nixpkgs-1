From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/81] haskellPackages: update stackage and hackage
Date: Sat, 21 Dec 2024 02:25:45 +0000
Message-ID: <354270.c2557959225@nixpkgs.nixlore.dev>
In-Reply-To: <354270@nixpkgs.nixlore.dev>
References: <354270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354270#issuecomment-2557959225
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### [haskell-updates build report from hydra](https://hydra.nixos.org/jobset/nixpkgs/haskell-updates)
*evaluation [1810539](https://hydra.nixos.org/eval/1810539) of nixpkgs commit [873b5ff](https://github.com/NixOS/nixpkgs/commits/873b5ff14545ee502918a74993cfb77b474e2805) as of 2024-12-21 01:55 UTC*

🔴 **Branch not mergeable**
  * `mergeable` jobset failed.
  * `maintained` jobset failed.

#### Build summary

 | Platform | Failed ❌ | DependencyFailed ❗ | Unfinished ⏳ | Success ✅ |
 | --- | --- | --- | --- | --- |
 | [x86_64-linux 🐧](https://hydra.nixos.org/eval/1810539?filter=.x86_64-linux) | 22 | 28 | 1 | 6644 |
#### Maintained Linux packages with build failure
- [x] [[🐧❌]](https://hydra.nixos.org/build/282180234) [haskellPackages.espial](https://hydra.nixos.org/eval/1810539?filter=haskellPackages.espial) @dalpd
- [x] [jacinda](https://hydra.nixos.org/eval/1810539?filter=jacinda) @sternenseemann
  - [[🐧❌]](https://hydra.nixos.org/build/282177603) [toplevel](https://hydra.nixos.org/eval/1810539?filter=jacinda)
  - [[🐧❌]](https://hydra.nixos.org/build/282180888) [haskellPackages](https://hydra.nixos.org/eval/1810539?filter=haskellPackages.jacinda)
- [x] [stack](https://hydra.nixos.org/eval/1810539?filter=stack) @cdepillabout
  - [[🐧❌]](https://hydra.nixos.org/build/282178984) [toplevel](https://hydra.nixos.org/eval/1810539?filter=stack)
  - [[🐧❌]](https://hydra.nixos.org/build/282175021) [haskellPackages](https://hydra.nixos.org/eval/1810539?filter=haskellPackages.stack)
#### Maintained Linux packages with failed dependency
- [ ] [cachix](https://hydra.nixos.org/eval/1810539?filter=cachix) @domenkozar
  - [[🐧❗]](https://hydra.nixos.org/build/282216443) [toplevel](https://hydra.nixos.org/eval/1810539?filter=cachix)
  - [[🐧❗]](https://hydra.nixos.org/build/282216399) [haskellPackages](https://hydra.nixos.org/eval/1810539?filter=haskellPackages.cachix)
- [ ] [ghc](https://hydra.nixos.org/eval/1810539?filter=ghc) @cdepillabout @guibou @maralorn @ncfavier @sternenseemann
  - [[🐧✅]](https://hydra.nixos.org/build/282176013) [haskellPackages](https://hydra.nixos.org/eval/1810539?filter=haskellPackages.ghc)
  - [[🐧❗]](https://hydra.nixos.org/build/282216434) [pkgsCross.ghcjs.haskell.packages.ghc98](https://hydra.nixos.org/eval/1810539?filter=pkgsCross.ghcjs.haskell.packages.ghc98.ghc)
  - [[🐧❗]](https://hydra.nixos.org/build/282216469) [pkgsCross.ghcjs.haskell.packages.ghcHEAD](https://hydra.nixos.org/eval/1810539?filter=pkgsCross.ghcjs.haskell.packages.ghcHEAD.ghc)
  - [[🐧❗]](https://hydra.nixos.org/build/282216412) [pkgsCross.ghcjs.haskellPackages](https://hydra.nixos.org/eval/1810539?filter=pkgsCross.ghcjs.haskellPackages.ghc)
- [x] [git-annex](https://hydra.nixos.org/eval/1810539?filter=git-annex) @peti @roosemberth
  - [[🐧❗]](https://hydra.nixos.org/build/282177295) [toplevel](https://hydra.nixos.org/eval/1810539?filter=git-annex)
  - [[🐧❗]](https://hydra.nixos.org/build/282177586) [haskellPackages](https://hydra.nixos.org/eval/1810539?filter=haskellPackages.git-annex)
- [ ] [haskell-language-server](https://hydra.nixos.org/eval/1810539?filter=haskell-language-server) @maralorn
  - [[🐧✅]](https://hydra.nixos.org/build/282175346) [toplevel](https://hydra.nixos.org/eval/1810539?filter=haskell-language-server)
  - [[🐧✅]](https://hydra.nixos.org/build/282176775) [haskell.packages.ghc9101](https://hydra.nixos.org/eval/1810539?filter=haskell.packages.ghc9101.haskell-language-server)
  - [[🐧✅]](https://hydra.nixos.org/build/282179723) [haskell.packages.ghc925](https://hydra.nixos.org/eval/1810539?filter=haskell.packages.ghc925.haskell-language-server)
  - [[🐧✅]](https://hydra.nixos.org/build/282177708) [haskell.packages.ghc926](https://hydra.nixos.org/eval/1810539?filter=haskell.packages.ghc926.haskell-language-server)
  - [[🐧✅]](https://hydra.nixos.org/build/282177099) [haskell.packages.ghc927](https://hydra.nixos.org/eval/1810539?filter=haskell.packages.ghc927.haskell-language-server)
  - [[🐧✅]](https://hydra.nixos.org/build/282179921) [haskell.packages.ghc928](https://hydra.nixos.org/eval/1810539?filter=haskell.packages.ghc928.haskell-language-server)
  - [[🐧✅]](https://hydra.nixos.org/build/282180385) [haskell.packages.ghc947](https://hydra.nixos.org/eval/1810539?filter=haskell.packages.ghc947.haskell-language-server)
  - [[🐧✅]](https://hydra.nixos.org/build/282180856) [haskell.packages.ghc948](https://hydra.nixos.org/eval/1810539?filter=haskell.packages.ghc948.haskell-language-server)
  - [[🐧✅]](https://hydra.nixos.org/build/282179799) [haskell.packages.ghc963](https://hydra.nixos.org/eval/1810539?filter=haskell.packages.ghc963.haskell-language-server)
  - [[🐧✅]](https://hydra.nixos.org/build/282174521) [haskell.packages.ghc964](https://hydra.nixos.org/eval/1810539?filter=haskell.packages.ghc964.haskell-language-server)
  - [[🐧✅]](https://hydra.nixos.org/build/282179197) [haskell.packages.ghc965](https://hydra.nixos.org/eval/1810539?filter=haskell.packages.ghc965.haskell-language-server)
  - [[🐧✅]](https://hydra.nixos.org/build/282181028) [haskell.packages.ghc966](https://hydra.nixos.org/eval/1810539?filter=haskell.packages.ghc966.haskell-language-server)
  - [[🐧✅]](https://hydra.nixos.org/build/282174741) [haskell.packages.ghc981](https://hydra.nixos.org/eval/1810539?filter=haskell.packages.ghc981.haskell-language-server)
  - [[🐧✅]](https://hydra.nixos.org/build/282178231) [haskell.packages.ghc982](https://hydra.nixos.org/eval/1810539?filter=haskell.packages.ghc982.haskell-language-server)
  - [[🐧✅]](https://hydra.nixos.org/build/282179198) [haskell.packages.ghc983](https://hydra.nixos.org/eval/1810539?filter=haskell.packages.ghc983.haskell-language-server)
  - [[🐧❗]](https://hydra.nixos.org/build/282177103) [haskell.packages.ghc984](https://hydra.nixos.org/eval/1810539?filter=haskell.packages.ghc984.haskell-language-server)
  - [[🐧✅]](https://hydra.nixos.org/build/282180311) [haskellPackages](https://hydra.nixos.org/eval/1810539?filter=haskellPackages.haskell-language-server)
- [ ] [[🐧❗]](https://hydra.nixos.org/build/282216410) [hci](https://hydra.nixos.org/eval/1810539?filter=hci) @roberth
- [ ] [[🐧❗]](https://hydra.nixos.org/build/282216427) [haskellPackages.hercules-ci-cli](https://hydra.nixos.org/eval/1810539?filter=haskellPackages.hercules-ci-cli) @roberth
- [ ] [[🐧❗]](https://hydra.nixos.org/build/282257610) [maintained](https://hydra.nixos.org/eval/1810539?filter=maintained) @cdepillabout @maralorn @ncfavier @sternenseemann
- [ ] [[🐧❗]](https://hydra.nixos.org/build/282216441) [mergeable](https://hydra.nixos.org/eval/1810539?filter=mergeable) @cdepillabout @maralorn @ncfavier @sternenseemann
#### Unmaintained packages with build failure
38 job(s)
- [ ] [ghc-lib-parser](https://hydra.nixos.org/eval/1810539?filter=ghc-lib-parser)  ⤴️ 19 | 70
  - [[🐧✅]](https://hydra.nixos.org/build/282177083) [haskell.packages.ghc8107](https://hydra.nixos.org/eval/1810539?filter=haskell.packages.ghc8107.ghc-lib-parser)
  - [[🐧✅]](https://hydra.nixos.org/build/282174764) [haskell.packages.ghc902](https://hydra.nixos.org/eval/1810539?filter=haskell.packages.ghc902.ghc-lib-parser)
  - [[🐧✅]](https://hydra.nixos.org/build/282180656) [haskell.packages.ghc925](https://hydra.nixos.org/eval/1810539?filter=haskell.packages.ghc925.ghc-lib-parser)
  - [[🐧✅]](https://hydra.nixos.org/build/282174747) [haskell.packages.ghc926](https://hydra.nixos.org/eval/1810539?filter=haskell.packages.ghc926.ghc-lib-parser)
  - [[🐧✅]](https://hydra.nixos.org/build/282179267) [haskell.packages.ghc927](https://hydra.nixos.org/eval/1810539?filter=haskell.packages.ghc927.ghc-lib-parser)
  - [[🐧✅]](https://hydra.nixos.org/build/282179832) [haskell.packages.ghc928](https://hydra.nixos.org/eval/1810539?filter=haskell.packages.ghc928.ghc-lib-parser)
  - [[🐧✅]](https://hydra.nixos.org/build/282180100) [haskell.packages.ghc947](https://hydra.nixos.org/eval/1810539?filter=haskell.packages.ghc947.ghc-lib-parser)
  - [[🐧✅]](https://hydra.nixos.org/build/282178972) [haskell.packages.ghc948](https://hydra.nixos.org/eval/1810539?filter=haskell.packages.ghc948.ghc-lib-parser)
  - [[🐧✅]](https://hydra.nixos.org/build/282178094) [haskell.packages.ghc963](https://hydra.nixos.org/eval/1810539?filter=haskell.packages.ghc963.ghc-lib-parser)
  - [[🐧✅]](https://hydra.nixos.org/build/282176137) [haskell.packages.ghc964](https://hydra.nixos.org/eval/1810539?filter=haskell.packages.ghc964.ghc-lib-parser)
  - [[🐧✅]](https://hydra.nixos.org/build/282177819) [haskell.packages.ghc965](https://hydra.nixos.org/eval/1810539?filter=haskell.packages.ghc965.ghc-lib-parser)
  - [[🐧✅]](https://hydra.nixos.org/build/282178467) [haskell.packages.ghc966](https://hydra.nixos.org/eval/1810539?filter=haskell.packages.ghc966.ghc-lib-parser)
  - [[🐧✅]](https://hydra.nixos.org/build/282180763) [haskell.packages.ghc981](https://hydra.nixos.org/eval/1810539?filter=haskell.packages.ghc981.ghc-lib-parser)
  - [[🐧✅]](https://hydra.nixos.org/build/282175458) [haskell.packages.ghc982](https://hydra.nixos.org/eval/1810539?filter=haskell.packages.ghc982.ghc-lib-parser)
  - [[🐧✅]](https://hydra.nixos.org/build/282176187) [haskell.packages.ghc983](https://hydra.nixos.org/eval/1810539?filter=haskell.packages.ghc983.ghc-lib-parser)
  - [[🐧❌]](https://hydra.nixos.org/build/282175099) [haskell.packages.ghc984](https://hydra.nixos.org/eval/1810539?filter=haskell.packages.ghc984.ghc-lib-parser)
  - [[🐧✅]](https://hydra.nixos.org/build/282175506) [haskellPackages](https://hydra.nixos.org/eval/1810539?filter=haskellPackages.ghc-lib-parser)
- [ ] [[🐧❌]](https://hydra.nixos.org/build/282177055) [haskellPackages.termbox-bindings-c](https://hydra.nixos.org/eval/1810539?filter=haskellPackages.termbox-bindings-c)  ⤴️ 4 | 4
- [ ] [[🐧❌]](https://hydra.nixos.org/build/282176056) [haskellPackages.lzma-conduit](https://hydra.nixos.org/eval/1810539?filter=haskellPackages.lzma-conduit)  ⤴️ 3 | 7
- [ ] [[🐧❌]](https://hydra.nixos.org/build/282178103) [haskellPackages.lbfgs](https://hydra.nixos.org/eval/1810539?filter=haskellPackages.lbfgs)  ⤴️ 2 | 3
- [ ] [[🐧❌]](https://hydra.nixos.org/build/282179482) [haskellPackages.HsSyck](https://hydra.nixos.org/eval/1810539?filter=haskellPackages.HsSyck)  ⤴️ 1 | 10
- [ ] [[🐧❌]](https://hydra.nixos.org/build/282179513) [haskellPackages.libxml-sax](https://hydra.nixos.org/eval/1810539?filter=haskellPackages.libxml-sax)  ⤴️ 0 | 21
- [ ] [darcs](https://hydra.nixos.org/eval/1810539?filter=darcs)  ⤴️ 0 | 1
  - [[🐧❌]](https://hydra.nixos.org/build/282180674) [toplevel](https://hydra.nixos.org/eval/1810539?filter=darcs)
  - [[🐧❌]](https://hydra.nixos.org/build/282177626) [haskellPackages](https://hydra.nixos.org/eval/1810539?filter=haskellPackages.darcs)
- [ ] [[🐧❌]](https://hydra.nixos.org/build/282180893) [haskellPackages.dhscanner-ast](https://hydra.nixos.org/eval/1810539?filter=haskellPackages.dhscanner-ast)  ⤴️ 0 | 1
- [ ] [[🐧❌]](https://hydra.nixos.org/build/282178852) [haskellPackages.bindings-libcddb](https://hydra.nixos.org/eval/1810539?filter=haskellPackages.bindings-libcddb)
- [ ] [[🐧❌]](https://hydra.nixos.org/build/282179090) [haskellPackages.diagrams-input](https://hydra.nixos.org/eval/1810539?filter=haskellPackages.diagrams-input)
- [ ] [[🐧❌]](https://hydra.nixos.org/build/282176202) [haskellPackages.gpu-vulkan-core](https://hydra.nixos.org/eval/1810539?filter=haskellPackages.gpu-vulkan-core)
- [ ] [[🐧❌]](https://hydra.nixos.org/build/282181177) [haskellPackages.hdf5-lite](https://hydra.nixos.org/eval/1810539?filter=haskellPackages.hdf5-lite)
- [ ] [[🐧❌]](https://hydra.nixos.org/build/282180795) [haskellPackages.miniterion](https://hydra.nixos.org/eval/1810539?filter=haskellPackages.miniterion)
- [ ] [[🐧❌]](https://hydra.nixos.org/build/282175703) [haskellPackages.posix-timer](https://hydra.nixos.org/eval/1810539?filter=haskellPackages.posix-timer)
- [ ] [[🐧❌]](https://hydra.nixos.org/build/282180175) [haskellPackages.powerqueue-distributed](https://hydra.nixos.org/eval/1810539?filter=haskellPackages.powerqueue-distributed)
- [ ] [[🐧❌]](https://hydra.nixos.org/build/282178131) [haskellPackages.relocant](https://hydra.nixos.org/eval/1810539?filter=haskellPackages.relocant)
- [ ] [[🐧❌]](https://hydra.nixos.org/build/282178661) [haskellPackages.sandwich-contexts](https://hydra.nixos.org/eval/1810539?filter=haskellPackages.sandwich-contexts)
- [ ] [[🐧❌]](https://hydra.nixos.org/build/282175434) [haskellPackages.servant-hateoas](https://hydra.nixos.org/eval/1810539?filter=haskellPackages.servant-hateoas)
- [ ] [[🐧❌]](https://hydra.nixos.org/build/282175333) [haskellPackages.xtea](https://hydra.nixos.org/eval/1810539?filter=haskellPackages.xtea)

#### Unmaintained packages with failed dependency
88 job(s)
- [ ] [microlens](https://hydra.nixos.org/eval/1810539?filter=microlens)  ⤴️ 168 | 600
  - [[🐧✅]](https://hydra.nixos.org/build/282178509) [haskellPackages](https://hydra.nixos.org/eval/1810539?filter=haskellPackages.microlens)
  - [[🐧❗]](https://hydra.nixos.org/build/282216417) [pkgsCross.ghcjs.haskell.packages.ghc98](https://hydra.nixos.org/eval/1810539?filter=pkgsCross.ghcjs.haskell.packages.ghc98.microlens)
  - [[🐧❗]](https://hydra.nixos.org/build/282216449) [pkgsCross.ghcjs.haskell.packages.ghcHEAD](https://hydra.nixos.org/eval/1810539?filter=pkgsCross.ghcjs.haskell.packages.ghcHEAD.microlens)
  - [[🐧❗]](https://hydra.nixos.org/build/282216465) [pkgsCross.ghcjs.haskellPackages](https://hydra.nixos.org/eval/1810539?filter=pkgsCross.ghcjs.haskellPackages.microlens)
- [ ] [ghc-lib-parser-ex](https://hydra.nixos.org/eval/1810539?filter=ghc-lib-parser-ex)  ⤴️ 13 | 44
  - [[🐧✅]](https://hydra.nixos.org/build/282177946) [haskell.packages.ghc8107](https://hydra.nixos.org/eval/1810539?filter=haskell.packages.ghc8107.ghc-lib-parser-ex)
  - [[🐧✅]](https://hydra.nixos.org/build/282174790) [haskell.packages.ghc902](https://hydra.nixos.org/eval/1810539?filter=haskell.packages.ghc902.ghc-lib-parser-ex)
  - [[🐧✅]](https://hydra.nixos.org/build/282176921) [haskell.packages.ghc925](https://hydra.nixos.org/eval/1810539?filter=haskell.packages.ghc925.ghc-lib-parser-ex)
  - [[🐧✅]](https://hydra.nixos.org/build/282177852) [haskell.packages.ghc926](https://hydra.nixos.org/eval/1810539?filter=haskell.packages.ghc926.ghc-lib-parser-ex)
  - [[🐧✅]](https://hydra.nixos.org/build/282179914) [haskell.packages.ghc927](https://hydra.nixos.org/eval/1810539?filter=haskell.packages.ghc927.ghc-lib-parser-ex)
  - [[🐧✅]](https://hydra.nixos.org/build/282176015) [haskell.packages.ghc928](https://hydra.nixos.org/eval/1810539?filter=haskell.packages.ghc928.ghc-lib-parser-ex)
  - [[🐧✅]](https://hydra.nixos.org/build/282179613) [haskell.packages.ghc947](https://hydra.nixos.org/eval/1810539?filter=haskell.packages.ghc947.ghc-lib-parser-ex)
  - [[🐧✅]](https://hydra.nixos.org/build/282179220) [haskell.packages.ghc948](https://hydra.nixos.org/eval/1810539?filter=haskell.packages.ghc948.ghc-lib-parser-ex)
  - [[🐧✅]](https://hydra.nixos.org/build/282176562) [haskell.packages.ghc963](https://hydra.nixos.org/eval/1810539?filter=haskell.packages.ghc963.ghc-lib-parser-ex)
  - [[🐧✅]](https://hydra.nixos.org/build/282180973) [haskell.packages.ghc964](https://hydra.nixos.org/eval/1810539?filter=haskell.packages.ghc964.ghc-lib-parser-ex)
  - [[🐧✅]](https://hydra.nixos.org/build/282181005) [haskell.packages.ghc965](https://hydra.nixos.org/eval/1810539?filter=haskell.packages.ghc965.ghc-lib-parser-ex)
  - [[🐧✅]](https://hydra.nixos.org/build/282175683) [haskell.packages.ghc966](https://hydra.nixos.org/eval/1810539?filter=haskell.packages.ghc966.ghc-lib-parser-ex)
  - [[🐧✅]](https://hydra.nixos.org/build/282180661) [haskell.packages.ghc981](https://hydra.nixos.org/eval/1810539?filter=haskell.packages.ghc981.ghc-lib-parser-ex)
  - [[🐧✅]](https://hydra.nixos.org/build/282177943) [haskell.packages.ghc982](https://hydra.nixos.org/eval/1810539?filter=haskell.packages.ghc982.ghc-lib-parser-ex)
  - [[🐧✅]](https://hydra.nixos.org/build/282180529) [haskell.packages.ghc983](https://hydra.nixos.org/eval/1810539?filter=haskell.packages.ghc983.ghc-lib-parser-ex)
  - [[🐧❗]](https://hydra.nixos.org/build/282176983) [haskell.packages.ghc984](https://hydra.nixos.org/eval/1810539?filter=haskell.packages.ghc984.ghc-lib-parser-ex)
  - [[🐧✅]](https://hydra.nixos.org/build/282181390) [haskellPackages](https://hydra.nixos.org/eval/1810539?filter=haskellPackages.ghc-lib-parser-ex)
- [ ] [ihaskell](https://hydra.nixos.org/eval/1810539?filter=ihaskell)  ⤴️ 7 | 17
  - [[🐧❗]](https://hydra.nixos.org/build/282216468) [toplevel](https://hydra.nixos.org/eval/1810539?filter=ihaskell)
  - [[🐧✅]](https://hydra.nixos.org/build/282177225) [haskellPackages](https://hydra.nixos.org/eval/1810539?filter=haskellPackages.ihaskell)
- [ ] [[🐧❗]](https://hydra.nixos.org/build/282175667) [haskellPackages.termbox-bindings-hs](https://hydra.nixos.org/eval/1810539?filter=haskellPackages.termbox-bindings-hs)  ⤴️ 3 | 3
- [ ] [[🐧❗]](https://hydra.nixos.org/build/282174880) [haskellPackages.termbox](https://hydra.nixos.org/eval/1810539?filter=haskellPackages.termbox)  ⤴️ 2 | 2
- [ ] [hoogle](https://hydra.nixos.org/eval/1810539?filter=hoogle)  ⤴️ 1 | 5
  - [[🐧✅]](https://hydra.nixos.org/build/282176971) [haskell.packages.ghc8107](https://hydra.nixos.org/eval/1810539?filter=haskell.packages.ghc8107.hoogle)
  - [[🐧✅]](https://hydra.nixos.org/build/282179097) [haskell.packages.ghc902](https://hydra.nixos.org/eval/1810539?filter=haskell.packages.ghc902.hoogle)
  - [[🐧❗]](https://hydra.nixos.org/build/282180233) [haskell.packages.ghc9101](https://hydra.nixos.org/eval/1810539?filter=haskell.packages.ghc9101.hoogle)
  - [[🐧✅]](https://hydra.nixos.org/build/282177962) [haskell.packages.ghc925](https://hydra.nixos.org/eval/1810539?filter=haskell.packages.ghc925.hoogle)
  - [[🐧✅]](https://hydra.nixos.org/build/282174366) [haskell.packages.ghc926](https://hydra.nixos.org/eval/1810539?filter=haskell.packages.ghc926.hoogle)
  - [[🐧✅]](https://hydra.nixos.org/build/282176349) [haskell.packages.ghc927](https://hydra.nixos.org/eval/1810539?filter=haskell.packages.ghc927.hoogle)
  - [[🐧✅]](https://hydra.nixos.org/build/282180989) [haskell.packages.ghc928](https://hydra.nixos.org/eval/1810539?filter=haskell.packages.ghc928.hoogle)
  - [[🐧✅]](https://hydra.nixos.org/build/282179378) [haskell.packages.ghc947](https://hydra.nixos.org/eval/1810539?filter=haskell.packages.ghc947.hoogle)
  - [[🐧✅]](https://hydra.nixos.org/build/282180135) [haskell.packages.ghc948](https://hydra.nixos.org/eval/1810539?filter=haskell.packages.ghc948.hoogle)
  - [[🐧✅]](https://hydra.nixos.org/build/282179670) [haskell.packages.ghc963](https://hydra.nixos.org/eval/1810539?filter=haskell.packages.ghc963.hoogle)
  - [[🐧✅]](https://hydra.nixos.org/build/282175474) [haskell.packages.ghc964](https://hydra.nixos.org/eval/1810539?filter=haskell.packages.ghc964.hoogle)
  - [[🐧✅]](https://hydra.nixos.org/build/282177719) [haskell.packages.ghc965](https://hydra.nixos.org/eval/1810539?filter=haskell.packages.ghc965.hoogle)
  - [[🐧✅]](https://hydra.nixos.org/build/282179627) [haskell.packages.ghc966](https://hydra.nixos.org/eval/1810539?filter=haskell.packages.ghc966.hoogle)
  - [[🐧✅]](https://hydra.nixos.org/build/282178863) [haskell.packages.ghc981](https://hydra.nixos.org/eval/1810539?filter=haskell.packages.ghc981.hoogle)
  - [[🐧✅]](https://hydra.nixos.org/build/282175394) [haskell.packages.ghc982](https://hydra.nixos.org/eval/1810539?filter=haskell.packages.ghc982.hoogle)
  - [[🐧✅]](https://hydra.nixos.org/build/282180308) [haskell.packages.ghc983](https://hydra.nixos.org/eval/1810539?filter=haskell.packages.ghc983.hoogle)
  - [[🐧✅]](https://hydra.nixos.org/build/282174639) [haskell.packages.ghc984](https://hydra.nixos.org/eval/1810539?filter=haskell.packages.ghc984.hoogle)
  - [[🐧✅]](https://hydra.nixos.org/build/282176201) [haskellPackages](https://hydra.nixos.org/eval/1810539?filter=haskellPackages.hoogle)
- [ ] [[🐧❗]](https://hydra.nixos.org/build/282178363) [haskellPackages.numeric-optimization](https://hydra.nixos.org/eval/1810539?filter=haskellPackages.numeric-optimization)  ⤴️ 1 | 2
- [ ] [hercules-ci-agent](https://hydra.nixos.org/eval/1810539?filter=hercules-ci-agent)  ⤴️ 1 | 1
  - [[🐧❗]](https://hydra.nixos.org/build/282216426) [toplevel](https://hydra.nixos.org/eval/1810539?filter=hercules-ci-agent)
  - [[🐧❗]](https://hydra.nixos.org/build/282216405) [haskellPackages](https://hydra.nixos.org/eval/1810539?filter=haskellPackages.hercules-ci-agent)
- [ ] [[🐧❗]](https://hydra.nixos.org/build/282180662) [haskellPackages.yaml-light](https://hydra.nixos.org/eval/1810539?filter=haskellPackages.yaml-light)  ⤴️ 0 | 5
- [ ] [[🐧❗]](https://hydra.nixos.org/build/282178430) [haskellPackages.gi-cogl](https://hydra.nixos.org/eval/1810539?filter=haskellPackages.gi-cogl)  ⤴️ 0 | 2
- [ ] [ghc-lib](https://hydra.nixos.org/eval/1810539?filter=ghc-lib)
  - [[🐧✅]](https://hydra.nixos.org/build/282179690) [haskell.packages.ghc8107](https://hydra.nixos.org/eval/1810539?filter=haskell.packages.ghc8107.ghc-lib)
  - [[🐧✅]](https://hydra.nixos.org/build/282174480) [haskell.packages.ghc902](https://hydra.nixos.org/eval/1810539?filter=haskell.packages.ghc902.ghc-lib)
  - [[🐧✅]](https://hydra.nixos.org/build/282175927) [haskell.packages.ghc925](https://hydra.nixos.org/eval/1810539?filter=haskell.packages.ghc925.ghc-lib)
  - [[🐧✅]](https://hydra.nixos.org/build/282179189) [haskell.packages.ghc926](https://hydra.nixos.org/eval/1810539?filter=haskell.packages.ghc926.ghc-lib)
  - [[🐧✅]](https://hydra.nixos.org/build/282176985) [haskell.packages.ghc927](https://hydra.nixos.org/eval/1810539?filter=haskell.packages.ghc927.ghc-lib)
  - [[🐧✅]](https://hydra.nixos.org/build/282176352) [haskell.packages.ghc928](https://hydra.nixos.org/eval/1810539?filter=haskell.packages.ghc928.ghc-lib)
  - [[🐧✅]](https://hydra.nixos.org/build/282178653) [haskell.packages.ghc947](https://hydra.nixos.org/eval/1810539?filter=haskell.packages.ghc947.ghc-lib)
  - [[🐧✅]](https://hydra.nixos.org/build/282177318) [haskell.packages.ghc948](https://hydra.nixos.org/eval/1810539?filter=haskell.packages.ghc948.ghc-lib)
  - [[🐧✅]](https://hydra.nixos.org/build/282181343) [haskell.packages.ghc963](https://hydra.nixos.org/eval/1810539?filter=haskell.packages.ghc963.ghc-lib)
  - [[🐧✅]](https://hydra.nixos.org/build/282179929) [haskell.packages.ghc964](https://hydra.nixos.org/eval/1810539?filter=haskell.packages.ghc964.ghc-lib)
  - [[🐧✅]](https://hydra.nixos.org/build/282181144) [haskell.packages.ghc965](https://hydra.nixos.org/eval/1810539?filter=haskell.packages.ghc965.ghc-lib)
  - [[🐧✅]](https://hydra.nixos.org/build/282174566) [haskell.packages.ghc966](https://hydra.nixos.org/eval/1810539?filter=haskell.packages.ghc966.ghc-lib)
  - [[🐧✅]](https://hydra.nixos.org/build/282179811) [haskell.packages.ghc981](https://hydra.nixos.org/eval/1810539?filter=haskell.packages.ghc981.ghc-lib)
  - [[🐧✅]](https://hydra.nixos.org/build/282177995) [haskell.packages.ghc982](https://hydra.nixos.org/eval/1810539?filter=haskell.packages.ghc982.ghc-lib)
  - [[🐧✅]](https://hydra.nixos.org/build/282179858) [haskell.packages.ghc983](https://hydra.nixos.org/eval/1810539?filter=haskell.packages.ghc983.ghc-lib)
  - [[🐧❗]](https://hydra.nixos.org/build/282175495) [haskell.packages.ghc984](https://hydra.nixos.org/eval/1810539?filter=haskell.packages.ghc984.ghc-lib)
  - [[🐧✅]](https://hydra.nixos.org/build/282177441) [haskellPackages](https://hydra.nixos.org/eval/1810539?filter=haskellPackages.ghc-lib)
- [ ] [[🐧❗]](https://hydra.nixos.org/build/282177107) [haskellPackages.hcwiid](https://hydra.nixos.org/eval/1810539?filter=haskellPackages.hcwiid)
- [ ] [hello](https://hydra.nixos.org/eval/1810539?filter=hello)
  - [[🐧✅]](https://hydra.nixos.org/build/282176503) [haskellPackages](https://hydra.nixos.org/eval/1810539?filter=haskellPackages.hello)
  - [[🐧❗]](https://hydra.nixos.org/build/282216419) [pkgsCross.ghcjs.haskell.packages.ghc98](https://hydra.nixos.org/eval/1810539?filter=pkgsCross.ghcjs.haskell.packages.ghc98.hello)
  - [[🐧❗]](https://hydra.nixos.org/build/282216401) [pkgsCross.ghcjs.haskell.packages.ghcHEAD](https://hydra.nixos.org/eval/1810539?filter=pkgsCross.ghcjs.haskell.packages.ghcHEAD.hello)
  - [[🐧❗]](https://hydra.nixos.org/build/282216432) [pkgsCross.ghcjs.haskellPackages](https://hydra.nixos.org/eval/1810539?filter=pkgsCross.ghcjs.haskellPackages.hello)
  - [[🐧✅]](https://hydra.nixos.org/build/282176136) [pkgsMusl.haskellPackages](https://hydra.nixos.org/eval/1810539?filter=pkgsMusl.haskellPackages.hello)
  - [[🐧✅]](https://hydra.nixos.org/build/282180176) [pkgsStatic.haskell.packages.native-bignum.ghc948](https://hydra.nixos.org/eval/1810539?filter=pkgsStatic.haskell.packages.native-bignum.ghc948.hello)
  - [[🐧✅]](https://hydra.nixos.org/build/282175393) [pkgsStatic.haskell.packages.native-bignum.ghc984](https://hydra.nixos.org/eval/1810539?filter=pkgsStatic.haskell.packages.native-bignum.ghc984.hello)
  - [[🐧✅]](https://hydra.nixos.org/build/282174707) [pkgsStatic.haskellPackages](https://hydra.nixos.org/eval/1810539?filter=pkgsStatic.haskellPackages.hello)
- [ ] [[🐧❗]](https://hydra.nixos.org/build/282257591) [haskellPackages.hgdal](https://hydra.nixos.org/eval/1810539?filter=haskellPackages.hgdal)
- [ ] [[🐧❗]](https://hydra.nixos.org/build/282174604) [haskellPackages.intel-powermon](https://hydra.nixos.org/eval/1810539?filter=haskellPackages.intel-powermon)
- [ ] [[🐧❗]](https://hydra.nixos.org/build/282179909) [haskellPackages.mplayer-spot](https://hydra.nixos.org/eval/1810539?filter=haskellPackages.mplayer-spot)
- [ ] [[🐧❗]](https://hydra.nixos.org/build/282179969) [haskellPackages.numeric-optimization-ad](https://hydra.nixos.org/eval/1810539?filter=haskellPackages.numeric-optimization-ad)
- [ ] [[🐧❗]](https://hydra.nixos.org/build/282178952) [haskellPackages.tasty-papi](https://hydra.nixos.org/eval/1810539?filter=haskellPackages.tasty-papi)
- [ ] [[🐧❗]](https://hydra.nixos.org/build/282181310) [haskellPackages.termbox-banana](https://hydra.nixos.org/eval/1810539?filter=haskellPackages.termbox-banana)
- [ ] [[🐧❗]](https://hydra.nixos.org/build/282176839) [haskellPackages.termbox-tea](https://hydra.nixos.org/eval/1810539?filter=haskellPackages.termbox-tea)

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
[mmsyn2](https://packdeps.haskellers.com/reverse/mmsyn2) ⤴️ 21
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

*⤴️: The number of packages that depend (directly or indirectly) on this package (if any). If two numbers are shown the first (lower) number considers only packages which currently have enabled hydra jobs, i.e. are not marked broken. The second (higher) number considers all packages.*

*Report generated with [maintainers/scripts/haskell/hydra-report.hs](https://github.com/NixOS/nixpkgs/blob/haskell-updates/maintainers/scripts/haskell/hydra-report.hs)*
