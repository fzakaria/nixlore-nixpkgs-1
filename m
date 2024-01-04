From: "benneti" <benneti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive broken fira font in lualatex (with fontsetup)
Date: Thu, 04 Jan 2024 17:18:03 +0000
Message-ID: <278718.c1877479243@nixpkgs.nixlore.dev>
In-Reply-To: <278718@nixpkgs.nixlore.dev>
References: <278718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278718#issuecomment-1877479243
X-GitHub-Login: benneti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thats strange, comparing with my log
```
nix-shell -p texliveFull --run 'lualatex test.tex'                                                                                                                                                                                                                                                             
these 4 paths will be fetched (122.29 MiB download, 265.22 MiB unpacked):
  /nix/store/rwpw4zlapbs7vvs5i1bgpqv8h0v0qyv2-fonts.conf
  /nix/store/5adwn1af7whrgiacc60hvzci0z7m76hx-texlive-2022-env
  /nix/store/1l41gakysqd5hhcq0kyv752y4gx6xa6s-texlive-2022-env-texmfdist
  /nix/store/x826vqcz42l8qysshnhzmppg6fr80vys-texlive-2022-env-texmfroot
copying path '/nix/store/1l41gakysqd5hhcq0kyv752y4gx6xa6s-texlive-2022-env-texmfdist' from 'https://cache.nixos.org'...
copying path '/nix/store/x826vqcz42l8qysshnhzmppg6fr80vys-texlive-2022-env-texmfroot' from 'https://cache.nixos.org'...
copying path '/nix/store/rwpw4zlapbs7vvs5i1bgpqv8h0v0qyv2-fonts.conf' from 'https://cache.nixos.org'...
copying path '/nix/store/5adwn1af7whrgiacc60hvzci0z7m76hx-texlive-2022-env' from 'https://cache.nixos.org'...
This is LuaHBTeX, Version 1.15.0 (TeX Live 2022/nixos.org) 
 restricted system commands enabled.
(./test.tex
LaTeX2e <2022-11-01> patch level 1
 L3 programming layer <2023-02-22>
(/nix/store/1l41gakysqd5hhcq0kyv752y4gx6xa6s-texlive-2022-env-texmfdist/tex/lat
ex/base/article.cls
Document Class: article 2022/07/02 v1.4n Standard LaTeX document class

(/nix/store/1l41gakysqd5hhcq0kyv752y4gx6xa6s-texlive-2022-env-texmfdist/tex/lat
ex/base/size10.clo))
(/nix/store/1l41gakysqd5hhcq0kyv752y4gx6xa6s-texlive-2022-env-texmfdist/tex/lat
ex/fontsetup/fontsetup.sty
fontsetup: Easy font setup by Antonis Tsolomitis

(/nix/store/1l41gakysqd5hhcq0kyv752y4gx6xa6s-texlive-2022-env-texmfdist/tex/lat
ex/fontspec/fontspec.sty
(/nix/store/1l41gakysqd5hhcq0kyv752y4gx6xa6s-texlive-2022-env-texmfdist/tex/lat
ex/l3packages/xparse/xparse.sty
(/nix/store/1l41gakysqd5hhcq0kyv752y4gx6xa6s-texlive-2022-env-texmfdist/tex/lat
ex/l3kernel/expl3.sty
(/nix/store/1l41gakysqd5hhcq0kyv752y4gx6xa6s-texlive-2022-env-texmfdist/tex/lat
ex/l3backend/l3backend-luatex.def)))
(/nix/store/1l41gakysqd5hhcq0kyv752y4gx6xa6s-texlive-2022-env-texmfdist/tex/lat
ex/fontspec/fontspec-luatex.sty
(/nix/store/1l41gakysqd5hhcq0kyv752y4gx6xa6s-texlive-2022-env-texmfdist/tex/lat
ex/base/fontenc.sty)
(/nix/store/1l41gakysqd5hhcq0kyv752y4gx6xa6s-texlive-2022-env-texmfdist/tex/lat
ex/fontspec/fontspec.cfg)))
(/nix/store/1l41gakysqd5hhcq0kyv752y4gx6xa6s-texlive-2022-env-texmfdist/tex/lat
ex/base/ifthen.sty)
(/nix/store/1l41gakysqd5hhcq0kyv752y4gx6xa6s-texlive-2022-env-texmfdist/tex/gen
eric/iftex/iftex.sty)
(/nix/store/1l41gakysqd5hhcq0kyv752y4gx6xa6s-texlive-2022-env-texmfdist/tex/lat
ex/fontsetup/fspfiraot.sty
(/nix/store/1l41gakysqd5hhcq0kyv752y4gx6xa6s-texlive-2022-env-texmfdist/tex/lat
ex/unicode-math/unicode-math.sty
(/nix/store/1l41gakysqd5hhcq0kyv752y4gx6xa6s-texlive-2022-env-texmfdist/tex/lat
ex/unicode-math/unicode-math-luatex.sty
(/nix/store/1l41gakysqd5hhcq0kyv752y4gx6xa6s-texlive-2022-env-texmfdist/tex/lat
ex/l3packages/l3keys2e/l3keys2e.sty)
(/nix/store/1l41gakysqd5hhcq0kyv752y4gx6xa6s-texlive-2022-env-texmfdist/tex/lat
ex/base/fix-cm.sty
(/nix/store/1l41gakysqd5hhcq0kyv752y4gx6xa6s-texlive-2022-env-texmfdist/tex/lat
ex/base/ts1enc.def))
(/nix/store/1l41gakysqd5hhcq0kyv752y4gx6xa6s-texlive-2022-env-texmfdist/tex/lat
ex/amsmath/amsmath.sty
For additional information on amsmath, use the `?' option.

(/nix/store/1l41gakysqd5hhcq0kyv752y4gx6xa6s-texlive-2022-env-texmfdist/tex/lat
ex/amsmath/amstext.sty
(/nix/store/1l41gakysqd5hhcq0kyv752y4gx6xa6s-texlive-2022-env-texmfdist/tex/lat
ex/amsmath/amsgen.sty))
(/nix/store/1l41gakysqd5hhcq0kyv752y4gx6xa6s-texlive-2022-env-texmfdist/tex/lat
ex/amsmath/amsbsy.sty)
(/nix/store/1l41gakysqd5hhcq0kyv752y4gx6xa6s-texlive-2022-env-texmfdist/tex/lat
ex/amsmath/amsopn.sty))
(/nix/store/1l41gakysqd5hhcq0kyv752y4gx6xa6s-texlive-2022-env-texmfdist/tex/lua
latex/lualatex-math/lualatex-math.sty
(/nix/store/1l41gakysqd5hhcq0kyv752y4gx6xa6s-texlive-2022-env-texmfdist/tex/lat
ex/etoolbox/etoolbox.sty))
(/nix/store/1l41gakysqd5hhcq0kyv752y4gx6xa6s-texlive-2022-env-texmfdist/tex/lat
ex/unicode-math/unicode-math-table.tex)))))
(/nix/store/1l41gakysqd5hhcq0kyv752y4gx6xa6s-texlive-2022-env-texmfdist/tex/lat
ex/lipsum/lipsum.sty
(/nix/store/1l41gakysqd5hhcq0kyv752y4gx6xa6s-texlive-2022-env-texmfdist/tex/lat
ex/lipsum/lipsum.ltd.tex)) (./test.aux)

Package lipsum Warning: Unknown language 'latin'. Hyphenation patterns for
(lipsum)                'english' will be used instead.
(lipsum)                
(lipsum)                With LuaTeX, lipsum requires babel to get proper
(lipsum)                hyphenation (you can use \usepackage[base]{babel}).


Overfull \hbox (0.17552pt too wide) in paragraph at lines 7--7
\TU/FiraSans-Regular.otf(0)/m/n/10 mau-ris. Nam arcu libero, non-ummy eget, con
-sectetuer id, vulpu-tate a, magna.

Overfull \hbox (2.42223pt too wide) in paragraph at lines 7--7
\TU/FiraSans-Regular.otf(0)/m/n/10 Donec ve-hic-ula au-gue eu neque. Pel-len-te
sque habi-tant morbi tris-tique senec-
[1{/nix/store/5adwn1af7whrgiacc60hvzci0z7m76hx-texlive-2022-env/share/texmf-var
/fonts/map/pdftex/updmap/pdftex.map}] [2] (./test.aux))
(see the transcript file for additional information)
 484 words of node memory still in use:
   6 hlist, 2 vlist, 2 rule, 2 glue, 4 kern, 1 glyph, 6 attribute, 52 glue_spec
, 6 attribute_list, 1 write nodes
   avail lists: 2:38,3:39,4:10,5:623,6:11,7:7343,9:118,10:8,11:554
</nix/store/1l41gakysqd5hhcq0kyv752y4gx6xa6s-texlive-2022-env-texmfdist/fonts/o
pentype/public/fira/FiraSans-Regular.otf>
Output written on test.pdf (2 pages, 11482 bytes).
Transcript written on test.log.
```
yours seems to load the font from the `texlive-fira` package while mine loads from the combined environment.
