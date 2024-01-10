From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.geopandas: 0.14.1 -> 0.14.2
Date: Wed, 10 Jan 2024 19:45:35 +0000
Message-ID: <279713.c1885599403@nixpkgs.nixlore.dev>
In-Reply-To: <279713@nixpkgs.nixlore.dev>
References: <279713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279713#issuecomment-1885599403
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just in case, it's OK on darwin:

Result of `nixpkgs-review pr 279713` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- python310Packages.bsuite
- python310Packages.bsuite.dist
- python311Packages.bsuite
- python311Packages.bsuite.dist

  20 packages built:

- python310Packages.folium
- python310Packages.folium.dist
- python310Packages.geopandas
- python310Packages.geopandas.dist
- python310Packages.osmnx
- python310Packages.osmnx.dist
- python310Packages.plotnine
- python310Packages.plotnine.dist
- python310Packages.wktutils
- python310Packages.wktutils.dist
- python311Packages.folium
- python311Packages.folium.dist
- python311Packages.geopandas
- python311Packages.geopandas.dist
- python311Packages.osmnx
- python311Packages.osmnx.dist
- python311Packages.plotnine
- python311Packages.plotnine.dist
- python311Packages.wktutils
- python311Packages.wktutils.dist
