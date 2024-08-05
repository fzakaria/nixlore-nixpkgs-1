From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.recipe-scrapers: 14.56.0 -> 15.0.0, mealie: 1.5.16 -> 1.5.19
Date: Mon, 05 Aug 2024 13:23:53 +0000
Message-ID: <332206.c2269071242@nixpkgs.nixlore.dev>
In-Reply-To: <332206@nixpkgs.nixlore.dev>
References: <332206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332206#issuecomment-2269071242
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tandoor-Recipes makes use of the `scrape_me` function which has been removed in this release. This has been fixed [on their development branch](https://github.com/TandoorRecipes/recipes/commit/028a8ddbda9fcd43e578d96a37855d6ba6274683#) but not yet cut into a release.
