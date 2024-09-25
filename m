From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [gnome] updates and fixes for gnome 47 and gcc 14
Date: Wed, 25 Sep 2024 16:39:08 +0000
Message-ID: <343127.c2374592717@nixpkgs.nixlore.dev>
In-Reply-To: <343127@nixpkgs.nixlore.dev>
References: <343127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343127#issuecomment-2374592717
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Merged:

8448f69573ce2ab99022ece6586c1e557a6c3cbf for g-s-d,
e2265d18dfa789fb7a03756b8bc3378598edb127 for gdm,
56df4b811ff37ab6e99538c6756b463a8d1610d2 for gnome-contacts,
36f62b29341f4b6c343cb9bb18b2c2336c939774 for glib,
db65c15447369966d2133dc3cb7c911b39a6be44 for at-spi2-core (also fixed diff url),
a3f88b33cad761f6f8845870ba76116f28991a49 for g-d-s,
79f566dd2e3ca6401442c059021e0dd23fe9730b for localsearch,
07bc1d0c06bf34e9371611823e41c98c342a1d39 for tinysparql (also fixed cli test in bd00ee6e1be2366dd99728b2d5eded73f3b2b966),
35ce371d6f523f1c4b6823ef0a8b8dbd2997d3ab for webkitgtk,
2a24dc85b5fbc70e69a8e651c598da4993c8a096 for gnome-session,
4909c379d12c0b237b50eb331da9e9c7241cb8a4 for seahorse,
07b01665427e66df5ec61892a3d2d9eda8340c29 for gnome-console (also fixed diff url),
734c2a77c44a95264272b0a4d45b028a9579834c for x-d-p-gnome,
d1171cb3880e2a024e45cbd1dd286858d1febb7d for orca (also fixed diff url and fixed rotten patch);

The gedit bump requires new tepl (with [api breaks](https://gitlab.gnome.org/World/gedit/libgedit-tepl/-/blob/6.11.0/docs/reference/api-breaks.xml#L313)) and other libgedit-* bumps, handled as bbf75a3c3e4fd7453ab14166eb631f9fbb345866 eade58d202e65fb8bf602bf5d4e2f74939999c2e e35907492cfa4f2630fb42c49fa28a566ee853fb f85803fd889665d3120c0950067a545c6a1c8fa6 ce8da7980164ba7ac7db37707475c775f768e256;
The GJS bump integrates [gobject-introspection-tests](https://gitlab.gnome.org/GNOME/gobject-introspection-tests) and need some fixups, initially handled as c5ff6dae0ae6b8d4bebdbc48f83fb83faed63383;
The GCC bump was [reverted](https://github.com/NixOS/nixpkgs/commit/41e40d8102d1ccbf717241fc259f25bd05ff596c) in staging-next, thus I would not look into 004a6422a0688b3f7594a1683aed285796debf84 and cf12629e3502dc772c2d128623ce4703dcfb0dc9 for now.

Thanks again! :heart:
