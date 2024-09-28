From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] treewide: drop explicitly added pythonImportsCheckHook
Date: Sat, 28 Sep 2024 17:34:41 +0000
Message-ID: <345146.c2380843239@nixpkgs.nixlore.dev>
In-Reply-To: <345146@nixpkgs.nixlore.dev>
References: <345146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345146#issuecomment-2380843239
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 345146` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  54 packages built:

- cdist
- cdist.dist
- cdist.doc
- cdist.man
- cffconvert (python312Packages.cffconvert)
- cffconvert.dist (python312Packages.cffconvert.dist)
- fontbakery (python312Packages.fontbakery)
- fontbakery.dist (python312Packages.fontbakery.dist)
- python311Packages.cffconvert
- python311Packages.cffconvert.dist
- python311Packages.fontbakery
- python311Packages.fontbakery.dist
- python311Packages.gftools
- python311Packages.gftools.dist
- python311Packages.notobuilder
- python311Packages.notobuilder.dist
- python311Packages.shaperglot
- python311Packages.shaperglot.dist
- python311Packages.sphinx-hoverxref
- python311Packages.sphinx-hoverxref.dist
- python311Packages.sphinx-hoverxref.doc
- python311Packages.sphinx-notfound-page
- python311Packages.sphinx-notfound-page.dist
- python311Packages.sphinx-notfound-page.doc
- python311Packages.sphinx-version-warning
- python311Packages.sphinx-version-warning.dist
- python311Packages.sphinx-version-warning.doc
- python311Packages.stringbrewer
- python311Packages.stringbrewer.dist
- python311Packages.vharfbuzz
- python311Packages.vharfbuzz.dist
- python312Packages.gftools
- python312Packages.gftools.dist
- python312Packages.notobuilder
- python312Packages.notobuilder.dist
- shaperglot (python312Packages.shaperglot)
- shaperglot.dist (python312Packages.shaperglot.dist)
- python312Packages.sphinx-hoverxref
- python312Packages.sphinx-hoverxref.dist
- python312Packages.sphinx-hoverxref.doc
- python312Packages.sphinx-notfound-page
- python312Packages.sphinx-notfound-page.dist
- python312Packages.sphinx-notfound-page.doc
- python312Packages.sphinx-version-warning
- python312Packages.sphinx-version-warning.dist
- python312Packages.sphinx-version-warning.doc
- python312Packages.stringbrewer
- python312Packages.stringbrewer.dist
- python312Packages.vharfbuzz
- python312Packages.vharfbuzz.dist
- rocmPackages.rocm-docs-core
- rocmPackages.rocm-docs-core.dist
- rocmPackages_5.rocm-docs-core
- rocmPackages_5.rocm-docs-core.dist
