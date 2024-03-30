From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [23.11] cimg: 3.3.1 -> 3.3.3
Date: Sat, 30 Mar 2024 20:36:22 +0000
Message-ID: <300303.c2028463592@nixpkgs.nixlore.dev>
In-Reply-To: <300303@nixpkgs.nixlore.dev>
References: <300303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300303#issuecomment-2028463592
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-review is happy on Linux x86_64 and aarch64, no new failures.

Result of `nixpkgs-review pr 300303` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- openroad

  14 packages built:

- cimg
- cimg.doc
- darktable
- gimp-with-plugins
- gimpPlugins.gmic
- gmic
- gmic-qt
- gmic.dev
- gmic.lib
- gmic.man
- imgcat
- osm2pgsql
- phash
- photoprism

Result of `nixpkgs-review pr 300303` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  15 packages built:

- cimg
- cimg.doc
- darktable
- gimp-with-plugins
- gimpPlugins.gmic
- gmic
- gmic-qt
- gmic.dev
- gmic.lib
- gmic.man
- imgcat
- openroad
- osm2pgsql
- phash
- photoprism
