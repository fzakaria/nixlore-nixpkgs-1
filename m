From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.booleanoperations: refactor
Date: Tue, 31 Dec 2024 07:39:16 +0000
Message-ID: <369431.c2566207785@nixpkgs.nixlore.dev>
In-Reply-To: <369431@nixpkgs.nixlore.dev>
References: <369431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369431#issuecomment-2566207785
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 369431`

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- kdePackages.umbrello
- kdePackages.umbrello.debug
- kdePackages.umbrello.dev
- kdePackages.umbrello.devtools

  :x: 11 packages failed to build:

- esphome
- esphome.dist
- ikiwiki-full
- looking-glass-client
- nomnatong
- python313Packages.gftools
- python313Packages.gftools.dist
- python313Packages.notobuilder
- python313Packages.notobuilder.dist
- python313Packages.nototools
- python313Packages.nototools.dist

  :white_check_mark: 166 packages built:

- anydesk
- apacheHttpdPackages.subversion
- apacheHttpdPackages.subversion.dev
- apacheHttpdPackages.subversion.man
- cabal2nix
- circt
- circt.dev
- circt.lib
- easytier
- fira-math
- fontbakery (python312Packages.fontbakery)
- fontbakery.dist (python312Packages.fontbakery.dist)
- gdu
- git-doc (git-doc.debug ,git-doc.doc ,gitFull.doc)
- gitFull
- gitFull.debug
- gitSVN
- gitSVN.debug
- gitSVN.doc
- hydra
- hydra.doc
- kdePackages.kdev-php
- kdePackages.kdev-php.debug
- kdePackages.kdev-php.dev
- kdePackages.kdev-php.devtools
- kdePackages.kdev-python
- kdePackages.kdev-python.debug
- kdePackages.kdev-python.dev
- kdePackages.kdev-python.devtools
- kdePackages.kdevelop
- kdePackages.kdevelop.debug
- kdePackages.kdevelop.dev
- kdePackages.kdevelop.devtools
- kdesvn
- lgogdownloader
- luarocks-packages-updater
- luarocks-packages-updater.dist
- nanoemoji (python312Packages.nanoemoji)
- nanoemoji.dist (python312Packages.nanoemoji.dist)
- nix-prefetch-scripts
- nix-prefetch-svn
- nix-update-source
- nix-update-source.dist
- noto-fonts-color-emoji
- openmoji-black
- openmoji-color
- owmods-cli
- patroni
- patroni.dist
- perl538Packages.SVNSimple
- perl538Packages.SVNSimple.devdoc
- perl540Packages.SVNSimple
- perl540Packages.SVNSimple.devdoc
- pkgsite
- python312Packages.afdko
- python312Packages.afdko.dist
- python312Packages.babelfont
- python312Packages.babelfont.dist
- python312Packages.booleanoperations
- python312Packages.booleanoperations.dist
- python312Packages.bumpfontversion
- python312Packages.bumpfontversion.dist
- python312Packages.cffsubr
- python312Packages.cffsubr.dist
- python312Packages.collidoscope
- python312Packages.collidoscope.dist
- python312Packages.diffenator2
- python312Packages.diffenator2.dist
- python312Packages.fontfeatures
- python312Packages.fontfeatures.dist
- python312Packages.fontmake
- python312Packages.fontmake.dist
- python312Packages.fontparts
- python312Packages.fontparts.dist
- python312Packages.gftools
- python312Packages.gftools.dist
- python312Packages.glyphsets
- python312Packages.glyphsets.dist
- python312Packages.glyphslib
- python312Packages.glyphslib.dist
- python312Packages.glyphtools
- python312Packages.glyphtools.dist
- python312Packages.notobuilder
- python312Packages.notobuilder.dist
- python312Packages.nototools
- python312Packages.nototools.dist
- python312Packages.pysvn
- shaperglot (python312Packages.shaperglot)
- shaperglot.dist (python312Packages.shaperglot.dist)
- python312Packages.statmake
- python312Packages.statmake.dist
- python312Packages.ufo2ft
- python312Packages.ufo2ft.dist
- python312Packages.ufomerge
- python312Packages.ufomerge.dist
- python312Packages.ufoprocessor
- python312Packages.ufoprocessor.dist
- python312Packages.vttlib
- python312Packages.vttlib.dist
- ydiff (python312Packages.ydiff)
- ydiff.dist (python312Packages.ydiff.dist)
- python313Packages.afdko
- python313Packages.afdko.dist
- python313Packages.babelfont
- python313Packages.babelfont.dist
- python313Packages.booleanoperations
- python313Packages.booleanoperations.dist
- python313Packages.bumpfontversion
- python313Packages.bumpfontversion.dist
- python313Packages.cffsubr
- python313Packages.cffsubr.dist
- python313Packages.collidoscope
- python313Packages.collidoscope.dist
- python313Packages.diffenator2
- python313Packages.diffenator2.dist
- python313Packages.fontbakery
- python313Packages.fontbakery.dist
- python313Packages.fontfeatures
- python313Packages.fontfeatures.dist
- python313Packages.fontmake
- python313Packages.fontmake.dist
- python313Packages.fontparts
- python313Packages.fontparts.dist
- python313Packages.glyphsets
- python313Packages.glyphsets.dist
- python313Packages.glyphslib
- python313Packages.glyphslib.dist
- python313Packages.glyphtools
- python313Packages.glyphtools.dist
- python313Packages.nanoemoji
- python313Packages.nanoemoji.dist
- python313Packages.pysvn
- python313Packages.shaperglot
- python313Packages.shaperglot.dist
- python313Packages.statmake
- python313Packages.statmake.dist
- python313Packages.ufo2ft
- python313Packages.ufo2ft.dist
- python313Packages.ufomerge
- python313Packages.ufomerge.dist
- python313Packages.ufoprocessor
- python313Packages.ufoprocessor.dist
- python313Packages.vttlib
- python313Packages.vttlib.dist
- python313Packages.ydiff
- python313Packages.ydiff.dist
- rapidsvn
- signal-desktop
- slackdump
- smc-chilanka
- smc-manjari
- subversion
- subversion.dev
- subversion.man
- subversionClient
- subversionClient.dev
- subversionClient.man
- svn-all-fast-export
- svn2git
- svnfs
- thcrap-steam-proton-wrapper
- twitter-color-emoji
- vcstool
- vcstool.dist
- whatsapp-emoji-font
- wp4nix
