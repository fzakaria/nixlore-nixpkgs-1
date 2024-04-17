From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphicsmagick: fix svg support
Date: Wed, 17 Apr 2024 14:59:32 +0000
Message-ID: <302786.c2061470750@nixpkgs.nixlore.dev>
In-Reply-To: <302786@nixpkgs.nixlore.dev>
References: <302786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302786#issuecomment-2061470750
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 302786` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages marked as broken and skipped:

- aws-workspaces
- octavePackages.fem-fenics
- octavePackages.image-acquisition
- octavePackages.level-set
- octavePackages.parallel
- octavePackages.sparsersb
- octavePackages.tisean
- octavePackages.vibes
- octavePackages.vrml

  10 packages failed to build:

- ansel
- darktable
- gimp-with-plugins
- gimpPlugins.gmic
- gmic
- gmic-qt
- gmic.dev
- gmic.lib
- gmic.man
- photoprism

  119 packages built:

- auto-multiple-choice
- bottles
- dosbox
- eduke32
- fastlane
- feishin
- fileshelter
- galaxy-buds-client
- gama
- gitlab
- gitlab-ee
- gnudatalanguage
- graphicsmagick
- graphicsmagick-imagemagick-compat
- graphicsmagick-imagemagick-compat.man
- graphicsmagick.man
- graphicsmagick_q16
- graphicsmagick_q16.man
- herwig
- jupyter-all
- keen4
- librsb
- megapixels
- minc_widgets
- octave
- octaveFull
- octavePackages.arduino
- octavePackages.audio
- octavePackages.bim
- octavePackages.bsltl
- octavePackages.cgi
- octavePackages.communications
- octavePackages.control
- octavePackages.data-smoothing
- octavePackages.database
- octavePackages.dataframe
- octavePackages.dicom
- octavePackages.divand
- octavePackages.doctest
- octavePackages.econometrics
- octavePackages.financial
- octavePackages.fits
- octavePackages.fpl
- octavePackages.fuzzy-logic-toolkit
- octavePackages.ga
- octavePackages.general
- octavePackages.generate_html
- octavePackages.geometry
- octavePackages.gsl
- octavePackages.image
- octavePackages.instrument-control
- octavePackages.interval
- octavePackages.io
- octavePackages.linear-algebra
- octavePackages.lssa
- octavePackages.ltfat
- octavePackages.mapping
- octavePackages.matgeom
- octavePackages.miscellaneous
- octavePackages.msh
- octavePackages.mvn
- octavePackages.nan
- octavePackages.ncarray
- octavePackages.netcdf
- octavePackages.nurbs
- octavePackages.ocl
- octavePackages.octclip
- octavePackages.octproj
- octavePackages.optics
- octavePackages.optim
- octavePackages.optiminterp
- octavePackages.quaternion
- octavePackages.queueing
- octavePackages.signal
- octavePackages.sockets
- octavePackages.splines
- octavePackages.statistics
- octavePackages.stk
- octavePackages.strings
- octavePackages.struct
- octavePackages.symbolic
- octavePackages.tsa
- octavePackages.video
- octavePackages.windows
- octavePackages.zeromq
- offpunk
- offpunk.dist
- open-watcom-v2
- open-watcom-v2-unwrapped
- openems
- pdf2djvu
- photoflare
- photoqt
- python311Packages.python-csxcad
- python311Packages.python-csxcad.dist
- python311Packages.python-openems
- python311Packages.python-openems.dist
- rivet (python311Packages.rivet)
- python312Packages.python-csxcad
- python312Packages.python-csxcad.dist
- python312Packages.python-openems
- python312Packages.python-openems.dist
- python312Packages.rivet
- redmine
- rubyPackages.jekyll-favicon (rubyPackages_3_1.jekyll-favicon)
- rubyPackages.mini_magick (rubyPackages_3_1.mini_magick)
- rubyPackages_3_2.jekyll-favicon
- rubyPackages_3_2.mini_magick
- rubyPackages_3_3.jekyll-favicon
- rubyPackages_3_3.mini_magick
- sherpa
- thepeg
- timg
- vdrPlugins.nopacity
- vdrPlugins.text2skin
- vpv
- wt (wt4)
- xastir
- xcode-install

failures were all OOM errors, lgtm
