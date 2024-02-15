From: "felixalbrigtsen" <felixalbrigtsen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update netsurf.browser and netsurf.lib*, fix on darwin
Date: Thu, 15 Feb 2024 11:05:03 +0000
Message-ID: <285118.c1945863287@nixpkgs.nixlore.dev>
In-Reply-To: <285118@nixpkgs.nixlore.dev>
References: <285118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285118#issuecomment-1945863287
X-GitHub-Login: felixalbrigtsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 285118` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- gimpPlugins.exposureBlend
- gimpPlugins.resynthesizer

  1 package failed to build:

- toppler

  29 packages built:

- gegl
- gegl.dev
- gegl.devdoc
- gimp
- gimp-with-plugins
- gimp.dev
- gimpPlugins.bimp
- gimpPlugins.farbfeld
- gimpPlugins.fourier
- gimpPlugins.gap
- gimpPlugins.gimplensfun
- gimpPlugins.gmic
- gimpPlugins.lightning
- gimpPlugins.lqrPlugin
- gimpPlugins.texturize
- gimpPlugins.waveletSharpen
- gnome-photos
- gnome-photos.installedTests
- imv
- imv.man
- netsurf.browser
- netsurf.libcss
- netsurf.libdom
- netsurf.libhubbub
- netsurf.libnsbmp
- netsurf.libnsgif
- netsurf.libnsutils
- netsurf.libparserutils
- netsurf.libsvgtiny

---

Result of `nixpkgs-review pr 285118` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- gimp-with-plugins
- toppler

  15 packages built:

- gegl
- gegl.dev
- gegl.devdoc
- gimp (gimpPlugins.gimp)
- gimp.dev (gimpPlugins.gimp.dev)
- gimpPlugins.gmic
- netsurf-browser (netsurf.browser)
- netsurf.libcss
- netsurf.libdom
- netsurf.libhubbub
- netsurf.libnsbmp
- netsurf.libnsgif
- netsurf.libnsutils
- netsurf.libparserutils
- netsurf.libsvgtiny
