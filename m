From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pydata-sphinx-theme: 0.15.1 -> 0.15.2
Date: Fri, 19 Jan 2024 19:08:09 +0000
Message-ID: <281949.r1833502284@nixpkgs.nixlore.dev>
In-Reply-To: <281949@nixpkgs.nixlore.dev>
References: <281949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281949#pullrequestreview-1833502284
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 281949` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages marked as broken and skipped:

- python312Packages.pydata-sphinx-theme
- python312Packages.pydata-sphinx-theme.dist
- python312Packages.quart
- python312Packages.quart-cors
- python312Packages.quart-cors.dist
- python312Packages.quart.dist
- python312Packages.sphinx-book-theme
- python312Packages.sphinx-book-theme.dist

  10 packages failed to build:

- dep-scan
- dep-scan.dist
- python311Packages.aioprometheus
- python311Packages.aioprometheus.dist
- python311Packages.quart
- python311Packages.quart-cors
- python311Packages.quart-cors.dist
- python311Packages.quart.dist
- rocmPackages.rocm-docs-core (rocmPackages_5.rocm-docs-core)
- rocmPackages.rocm-docs-core.dist (rocmPackages_5.rocm-docs-core.dist)

  10 packages built:

- beets-unstable (beetsPackages.beets-unstable)
- beets-unstable.dist (beetsPackages.beets-unstable.dist)
- beets-unstable.doc (beetsPackages.beets-unstable.doc)
- beets-unstable.man (beetsPackages.beets-unstable.man)
- python311Packages.jupyter-book
- python311Packages.jupyter-book.dist
- python311Packages.pydata-sphinx-theme
- python311Packages.pydata-sphinx-theme.dist
- python311Packages.sphinx-book-theme
- python311Packages.sphinx-book-theme.dist

Failed packages fail before this PR too, no new failures.

Reviewed-by: gepbird <gepbird@users.noreply.github.com>
