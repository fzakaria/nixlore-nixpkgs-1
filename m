From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libspectre: 0.2.7 -> 0.2.12
Date: Wed, 13 Dec 2023 12:41:30 +0000
Message-ID: <268549.c1853847688@nixpkgs.nixlore.dev>
In-Reply-To: <268549@nixpkgs.nixlore.dev>
References: <268549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268549#issuecomment-1853847688
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Reviewed points

Result of `nixpkgs-review pr 268549` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- calligra

  1 package failed to build:

- manga-cli

  60 packages built:

- cantor (libsForQt5.cantor ,plasma5Packages.cantor)
- cinnamon.xreader
- deco
- deepin.deepin-reader
- denemo
- enlightenment.econnman
- enlightenment.ecrire
- enlightenment.efl
- enlightenment.enlightenment
- enlightenment.ephoto
- enlightenment.evisum
- enlightenment.rage
- enlightenment.terminology
- evince (gnome.evince)
- evince.dev (gnome.evince.dev)
- evince.devdoc (gnome.evince.devdoc)
- farge
- feh
- feh.doc
- feh.man
- fontpreview
- glom
- glom.dev
- glom.devdoc
- glom.doc
- glom.lib
- gnome.sushi
- hqplayer-desktop
- hqplayer-desktop.doc
- imlib2Full
- imlib2Full.bin
- imlib2Full.dev
- kile
- labplot
- libsForQt5.okular (plasma5Packages.okular)
- libspectre
- mate.atril
- multilockscreen
- nsxiv
- nsxiv.doc
- nsxiv.man
- phosh
- phosh-mobile-settings
- pqiv
- python310Packages.pythonefl
- python310Packages.pythonefl.dist
- python310Packages.pywal
- python310Packages.pywal.dist
- python311Packages.pythonefl
- python311Packages.pythonefl.dist
- pywal (python311Packages.pywal)
- pywal.dist (python311Packages.pywal.dist)
- qiv
- qpdfview
- stylish
- sxiv
- vimPlugins.openscad-nvim
- wpgtk
- wpgtk.dist
- zathura

- [X] package name fits guidelines
- [X] package version fits guidelines
- [X] package builds on x86_64-linux
- [X] executables tested on x86_64-linux
- [ ] all depending packages build
    - The `manga-cli` package failed to build
- [X] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
- [X] patches that are remotely available are fetched rather than vendored
