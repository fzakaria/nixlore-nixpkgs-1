From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inkex: fix tests on darwin
Date: Thu, 22 Aug 2024 08:27:28 +0000
Message-ID: <336109.c2304078925@nixpkgs.nixlore.dev>
In-Reply-To: <336109@nixpkgs.nixlore.dev>
References: <336109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336109#issuecomment-2304078925
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 336109` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

2 packages marked as broken and skipped:

- inkscape-extensions.silhouette
- inkscape-extensions.silhouette.dist

9 packages built:

- inkscape-extensions.applytransforms
- python311Packages.inkex
- python311Packages.inkex.dist
- python311Packages.svg2tikz
- python311Packages.svg2tikz.dist
- python312Packages.inkex
- python312Packages.inkex.dist
- svg2tikz (python312Packages.svg2tikz)
- svg2tikz.dist (python312Packages.svg2tikz.dist)
