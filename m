From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rasterio: ignore tests failing on PytestRemovedIn8Warning
Date: Mon, 15 Apr 2024 20:47:24 +0000
Message-ID: <301834.c2057779558@nixpkgs.nixlore.dev>
In-Reply-To: <301834@nixpkgs.nixlore.dev>
References: <301834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301834#issuecomment-2057779558
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Has this been reported/fixed upstream? It doesn't seem to be the subject of any [upstream issues](https://github.com/search?q=repo%3Arasterio%2Frasterio+PytestRemovedIn8Warning&type=issues)/PRs.

Looks like this is not a problem anymore with rasterio 1.3.10 (https://github.com/NixOS/nixpkgs/pull/304358)
