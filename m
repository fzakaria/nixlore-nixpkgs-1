From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update netsurf.browser and netsurf.lib*, fix on darwin
Date: Wed, 07 Feb 2024 23:30:02 +0000
Message-ID: <285118.c1933111718@nixpkgs.nixlore.dev>
In-Reply-To: <285118@nixpkgs.nixlore.dev>
References: <285118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285118#issuecomment-1933111718
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 285118` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- gimp-with-plugins
- toppler

  6 packages failed to build:

- netsurf-browser (netsurf.browser)
- netsurf.libcss
- netsurf.libdom
- netsurf.libhubbub
- netsurf.libparserutils
- netsurf.libsvgtiny

  9 packages built:

- gegl
- gegl.dev
- gegl.devdoc
- gimp (gimpPlugins.gimp)
- gimp.dev (gimpPlugins.gimp.dev)
- gimpPlugins.gmic
- netsurf.libnsbmp
- netsurf.libnsgif
- netsurf.libnsutils
