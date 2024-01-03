From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.postgis: build minimal gdal version
Date: Wed, 03 Jan 2024 09:11:09 +0000
Message-ID: <276348.c1875047055@nixpkgs.nixlore.dev>
In-Reply-To: <276348@nixpkgs.nixlore.dev>
References: <276348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276348#issuecomment-1875047055
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Will this limit the features of PostGIS or does PostGIS only ever use GDAL/OGR features also provided by `gdalMinimal`?

Sorry for late answer. I updated PR description with the list of disabled features in `gdalMinimal`.

GDAL should be used only for Postgis Raster extension.
