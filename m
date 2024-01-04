From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive broken fira font in lualatex (with fontsetup)
Date: Thu, 04 Jan 2024 17:04:47 +0000
Message-ID: <278718.c1877460500@nixpkgs.nixlore.dev>
In-Reply-To: <278718@nixpkgs.nixlore.dev>
References: <278718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278718#issuecomment-1877460500
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't reproduce.

![image](https://github.com/NixOS/nixpkgs/assets/245573/1fcda072-4b63-4680-a74f-35b9ea50af2a)
```
lualatex test.tex
This is LuaHBTeX, Version 1.15.0 (Web2C 2022/nixos.org) 
 restricted system commands enabled.
(./test.tex
LaTeX2e <2022-11-01> patch level 1
 L3 programming layer <2023-02-22>
(/nix/store/8qk9nl1rsfwawdlq8x517l877f9zmzdk-texlive-combined-full-2022.2022122
7-texmf/tex/latex/base/article.cls
Document Class: article 2022/07/02 v1.4n Standard LaTeX document class

(/nix/store/8qk9nl1rsfwawdlq8x517l877f9zmzdk-texlive-combined-full-2022.2022122
7-texmf/tex/latex/base/size10.clo))
(/nix/store/8qk9nl1rsfwawdlq8x517l877f9zmzdk-texlive-combined-full-2022.2022122
7-texmf/tex/latex/fontsetup/fontsetup.sty
fontsetup: Easy font setup by Antonis Tsolomitis

(/nix/store/8qk9nl1rsfwawdlq8x517l877f9zmzdk-texlive-combined-full-2022.2022122
7-texmf/tex/latex/fontspec/fontspec.sty
(/nix/store/8qk9nl1rsfwawdlq8x517l877f9zmzdk-texlive-combined-full-2022.2022122
7-texmf/tex/latex/l3packages/xparse/xparse.sty
(/nix/store/8qk9nl1rsfwawdlq8x517l877f9zmzdk-texlive-combined-full-2022.2022122
7-texmf/tex/latex/l3kernel/expl3.sty
(/nix/store/8qk9nl1rsfwawdlq8x517l877f9zmzdk-texlive-combined-full-2022.2022122
7-texmf/tex/latex/l3backend/l3backend-luatex.def)))
(/nix/store/8qk9nl1rsfwawdlq8x517l877f9zmzdk-texlive-combined-full-2022.2022122
7-texmf/tex/latex/fontspec/fontspec-luatex.sty
(/nix/store/8qk9nl1rsfwawdlq8x517l877f9zmzdk-texlive-combined-full-2022.2022122
7-texmf/tex/latex/base/fontenc.sty)
(/nix/store/8qk9nl1rsfwawdlq8x517l877f9zmzdk-texlive-combined-full-2022.2022122
7-texmf/tex/latex/fontspec/fontspec.cfg)))
(/nix/store/8qk9nl1rsfwawdlq8x517l877f9zmzdk-texlive-combined-full-2022.2022122
7-texmf/tex/latex/base/ifthen.sty)
(/nix/store/8qk9nl1rsfwawdlq8x517l877f9zmzdk-texlive-combined-full-2022.2022122
7-texmf/tex/generic/iftex/iftex.sty)
(/nix/store/8qk9nl1rsfwawdlq8x517l877f9zmzdk-texlive-combined-full-2022.2022122
7-texmf/tex/latex/fontsetup/fspfiraot.sty
(/nix/store/8qk9nl1rsfwawdlq8x517l877f9zmzdk-texlive-combined-full-2022.2022122
7-texmf/tex/latex/unicode-math/unicode-math.sty
(/nix/store/8qk9nl1rsfwawdlq8x517l877f9zmzdk-texlive-combined-full-2022.2022122
7-texmf/tex/latex/unicode-math/unicode-math-luatex.sty
(/nix/store/8qk9nl1rsfwawdlq8x517l877f9zmzdk-texlive-combined-full-2022.2022122
7-texmf/tex/latex/l3packages/l3keys2e/l3keys2e.sty)
(/nix/store/8qk9nl1rsfwawdlq8x517l877f9zmzdk-texlive-combined-full-2022.2022122
7-texmf/tex/latex/base/fix-cm.sty
(/nix/store/8qk9nl1rsfwawdlq8x517l877f9zmzdk-texlive-combined-full-2022.2022122
7-texmf/tex/latex/base/ts1enc.def))
(/nix/store/8qk9nl1rsfwawdlq8x517l877f9zmzdk-texlive-combined-full-2022.2022122
7-texmf/tex/latex/amsmath/amsmath.sty
For additional information on amsmath, use the `?' option.

(/nix/store/8qk9nl1rsfwawdlq8x517l877f9zmzdk-texlive-combined-full-2022.2022122
7-texmf/tex/latex/amsmath/amstext.sty
(/nix/store/8qk9nl1rsfwawdlq8x517l877f9zmzdk-texlive-combined-full-2022.2022122
7-texmf/tex/latex/amsmath/amsgen.sty))
(/nix/store/8qk9nl1rsfwawdlq8x517l877f9zmzdk-texlive-combined-full-2022.2022122
7-texmf/tex/latex/amsmath/amsbsy.sty)
(/nix/store/8qk9nl1rsfwawdlq8x517l877f9zmzdk-texlive-combined-full-2022.2022122
7-texmf/tex/latex/amsmath/amsopn.sty))
(/nix/store/8qk9nl1rsfwawdlq8x517l877f9zmzdk-texlive-combined-full-2022.2022122
7-texmf/tex/lualatex/lualatex-math/lualatex-math.sty
(/nix/store/8qk9nl1rsfwawdlq8x517l877f9zmzdk-texlive-combined-full-2022.2022122
7-texmf/tex/latex/etoolbox/etoolbox.sty))
(/nix/store/8qk9nl1rsfwawdlq8x517l877f9zmzdk-texlive-combined-full-2022.2022122
7-texmf/tex/latex/unicode-math/unicode-math-table.tex)))))
(/nix/store/8qk9nl1rsfwawdlq8x517l877f9zmzdk-texlive-combined-full-2022.2022122
7-texmf/tex/latex/lipsum/lipsum.sty
(/nix/store/8qk9nl1rsfwawdlq8x517l877f9zmzdk-texlive-combined-full-2022.2022122
7-texmf/tex/latex/lipsum/lipsum.ltd.tex))
No file test.aux.

Package lipsum Warning: Unknown language 'latin'. Hyphenation patterns for
(lipsum)                'english' will be used instead.
(lipsum)                
(lipsum)                With LuaTeX, lipsum requires babel to get proper
(lipsum)                hyphenation (you can use \usepackage[base]{babel}).

[1{/nix/store/6fwx1sd2gdv6gn72rp8icjpr97nx28iw-texlive-combined-full-2022.20221
227/share/texmf-var/fonts/map/pdftex/updmap/pdftex.map}] [2] (./test.aux))
 484 words of node memory still in use:
   6 hlist, 2 vlist, 2 rule, 2 glue, 4 kern, 1 glyph, 6 attribute, 52 glue_spec
, 6 attribute_list, 1 write nodes
   avail lists: 2:38,3:41,4:14,5:1024,6:11,7:7347,9:118,10:9,11:554
</nix/store/yqk0id5a7c7fqjkgj5npvg8cfyl0paws-texlive-fira-4.3/fonts/opentype/pu
blic/fira/FiraSans-Regular.otf>
Output written on test.pdf (2 pages, 10771 bytes).
Transcript written on test.log.
```
cc @xworld21
