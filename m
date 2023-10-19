From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] saga: 9.1.1 -> 9.2.0
Date: Thu, 19 Oct 2023 12:34:13 +0000
Message-ID: <261962.c1770888315@nixpkgs.nixlore.dev>
In-Reply-To: <261962@nixpkgs.nixlore.dev>
References: <261962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261962#issuecomment-1770888315
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Saga built and tested with QGIS test data:

```bash
nix-build -A saga
```
```
./result/bin/saga_cmd ta_lighting 0 -ELEVATION=../../../osgeo/qgis/code/tests/testdata/3d/dtm.tif -SHADE=shade.tif
____________________________

   #####   ##   #####    ##
  ###     ###  ##       ###
   ###   # ## ##  #### # ##
    ### ##### ##    # #####
 ##### #   ##  ##### #   ##
____________________________

SAGA Version: 9.2.0

____________________________
library path: /nix/store/c5ykl13vkicaaa1ap6saknn5s9nwv5i7-saga-9.2.0/lib/saga/
library path: /nix/store/c5ykl13vkicaaa1ap6saknn5s9nwv5i7-saga-9.2.0/lib/saga/
library name: libta_lighting
library     : ta_lighting
tool        : Analytical Hillshading
identifier  : 0
author      : O.Conrad, V.Wichmann (c) 2003-2013
processors  : 16 [16]
____________________________

loading: dtm

100%
[Analytical Hillshading] Execution started...

__________
[Analytical Hillshading] Parameters:

Grid System: 2; 900x 900y; 321000.997133x 129000.999670y
Elevation: dtm
Analytical Hillshading: Analytical Hillshading
Shading Method: Standard
Sun's Position: azimuth and height
Azimuth: 315
Height: 45
Exaggeration: 1
Unit: radians


100%
__________
total execution time: 0 milliseconds (less than 1 millisecond)

[Analytical Hillshading] Execution succeeded (less than 1 millisecond)

Saving grid: shade.tif...
Export GeoTIFF
Band 1

100%
100%
okay
```
```
file shade.tif
shade.tif: Big TIFF image data, little-endian
```
