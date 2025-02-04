From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: standardize JDKs on darwin
Date: Tue, 04 Feb 2025 01:37:21 +0000
Message-ID: <375212.c2632563939@nixpkgs.nixlore.dev>
In-Reply-To: <375212@nixpkgs.nixlore.dev>
References: <375212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375212#issuecomment-2632563939
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran `hydra-check` on the failed packages. The following report as successful:

### `x86_64-darwin`
- python312Packages.mapclassify
- python312Packages.momepy
### `aarch64-darwin`
- gama
- gdal (python312Packages.gdal)
- gmt
- haskellPackages.hgdal
- mapproxy
- mapserver
- open-webui
- python312Packages.bsuite
- python312Packages.cartopy
- python312Packages.django-bootstrap4
- python312Packages.django-bootstrap5
- python312Packages.drf-extra-fields
- python312Packages.fiona
- python312Packages.folium
- python312Packages.geoarrow-pandas
- python312Packages.geoarrow-pyarrow
- python312Packages.geodatasets
- python312Packages.geopandas
- python312Packages.geoparquet
- python312Packages.inequality
- python312Packages.libpysal
- python312Packages.mapclassify
- python312Packages.momepy
- python312Packages.morecantile
- python312Packages.msticpy
- python312Packages.netbox-documents
- python312Packages.osmnx
- python312Packages.pandera
- python312Packages.plotnine
- python312Packages.pygmt
- python312Packages.pyogrio
- python312Packages.rasterio
- python312Packages.rioxarray
- python312Packages.wktutils
- python313Packages.django-bootstrap4
- python313Packages.django-bootstrap5
- python313Packages.drf-extra-fields
- python313Packages.gdal
- python313Packages.netbox-documents
- python313Packages.pygmt
- python313Packages.pyogrio
- sage
- sageWithDoc
- survex
