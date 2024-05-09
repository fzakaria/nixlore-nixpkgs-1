From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.{glyphslib, glyphsets}: update to unbreak
Date: Thu, 09 May 2024 06:12:56 +0000
Message-ID: <310282.c2102012610@nixpkgs.nixlore.dev>
In-Reply-To: <310282@nixpkgs.nixlore.dev>
References: <310282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310282#issuecomment-2102012610
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

migrating fontmake to pyproject fixes the immediate build error but now needs updated dependencies from staging-next and an update to ufo2ft which needs to go thru staging. fira-math fails due to fontmake (also broken on master)

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages failed to build:

- fira-math
- python311Packages.fontmake
- python311Packages.fontmake.dist
- python312Packages.fontmake
- python312Packages.fontmake.dist

  28 packages built:

- fontbakery (python311Packages.fontbakery)
- fontbakery.dist (python311Packages.fontbakery.dist)
- python311Packages.babelfont
- python311Packages.babelfont.dist
- python311Packages.collidoscope
- python311Packages.collidoscope.dist
- python311Packages.fontfeatures
- python311Packages.fontfeatures.dist
- python311Packages.glyphsets
- python311Packages.glyphsets.dist
- python311Packages.glyphslib
- python311Packages.glyphslib.dist
- python311Packages.glyphtools
- python311Packages.glyphtools.dist
- python312Packages.babelfont
- python312Packages.babelfont.dist
- python312Packages.collidoscope
- python312Packages.collidoscope.dist
- python312Packages.fontbakery
- python312Packages.fontbakery.dist
- python312Packages.fontfeatures
- python312Packages.fontfeatures.dist
- python312Packages.glyphsets
- python312Packages.glyphsets.dist
- python312Packages.glyphslib
- python312Packages.glyphslib.dist
- python312Packages.glyphtools
- python312Packages.glyphtools.dist
