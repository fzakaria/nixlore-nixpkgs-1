From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rasterio: 1.3.8 -> 1.3.9
Date: Sat, 04 Nov 2023 20:46:24 +0000
Message-ID: <265513.c1793550349@nixpkgs.nixlore.dev>
In-Reply-To: <265513@nixpkgs.nixlore.dev>
References: <265513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265513#issuecomment-1793550349
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manual testing with QGIS test dataset:

```
./result/bin/rio info ../../../osgeo/qgis/code/tests/testdata/raster_layer.tiff
{"blockysize": 6, "bounds": [-124.09128184172698, 10.079730755, -74.74135956027303, 56.207996389], "colorinterp": ["red", "green", "blue", "alpha"], "count": 4, "crs": "EPSG:4326", "descriptions": [null, null, null, null], "driver": "GTiff", "dtype": "uint8", "height": 315, "indexes": [1, 2, 3, 4], "interleave": "pixel", "lnglat": [-99.416320701, 33.143863572], "mask_flags": [["per_dataset", "alpha"], ["per_dataset", "alpha"], ["per_dataset", "alpha"], ["all_valid"]], "nodata": null, "res": [0.14643893852063491, 0.14643893852063491], "shape": [315, 337], "tiled": false, "transform": [0.14643893852063491, 0.0, -124.09128184172698, 0.0, -0.14643893852063491, 56.207996389, 0.0, 0.0, 1.0], "units": [null, null, null, null], "width": 337}
```
