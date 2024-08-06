From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netcdf: fix darwin and more broadly clang builds
Date: Tue, 06 Aug 2024 18:09:53 +0000
Message-ID: <330670.c2271863416@nixpkgs.nixlore.dev>
In-Reply-To: <330670@nixpkgs.nixlore.dev>
References: <330670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330670#issuecomment-2271863416
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 330670` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

48 packages marked as broken and skipped:

- c3d
- ezminc
- gplates
- labplot
- nco
- netcdfcxx4
- python311Packages.bambi
- python311Packages.bambi.dist
- python311Packages.flowmc
- python311Packages.flowmc.dist
- python311Packages.intensity-normalization
- python311Packages.intensity-normalization.dist
- python311Packages.medpy
- python311Packages.medpy.dist
- python311Packages.pydicom-seg
- python311Packages.pydicom-seg.dist
- python311Packages.pygmt
- python311Packages.pygmt.dist
- python311Packages.pymc
- python311Packages.pymc.dist
- python311Packages.pymedio
- python311Packages.pymedio.dist
- python311Packages.pyradiomics
- python311Packages.pyradiomics.dist
- python311Packages.shimmy
- python311Packages.shimmy.dist
- python311Packages.torchio
- python311Packages.torchio.dist
- python311Packages.worldengine
- python311Packages.worldengine.dist
- python312Packages.medpy
- python312Packages.medpy.dist
- python312Packages.pydicom-seg
- python312Packages.pydicom-seg.dist
- python312Packages.pygmt
- python312Packages.pygmt.dist
- python312Packages.pymedio
- python312Packages.pymedio.dist
- python312Packages.pyradiomics
- python312Packages.pyradiomics.dist
- python312Packages.shimmy
- python312Packages.shimmy.dist
- python312Packages.torchio
- python312Packages.torchio.dist
- python312Packages.worldengine
- python312Packages.worldengine.dist
- worldengine-cli
- worldengine-cli.dist

  2 packages failed to build and already failed to build on hydra master:

- pymol: plain log <https://termbin.com/qy0v>
- python312Packages.wrf-python: plain log <https://termbin.com/8l69>

  25 packages failed to build and are new build failures:

- grass: plain log <https://termbin.com/6rsh>
- merkaartor: log was empty
- mni_autoreg: plain log <https://termbin.com/5ggm>
- pymol.dist: plain log <https://termbin.com/s74s>
- python311Packages.arviz: log was empty
- python311Packages.arviz.dist: log was empty
- python311Packages.bsuite: log was empty
- python311Packages.bsuite.dist: log was empty
- python311Packages.corner: log was empty
- python311Packages.corner.dist: log was empty
- python311Packages.plotnine: plain log <https://termbin.com/hx69>
- python311Packages.plotnine.dist: plain log <https://termbin.com/0l26>
- python311Packages.qcodes: plain log <https://termbin.com/nrkq>
- python311Packages.qcodes-contrib-drivers: log was empty
- python311Packages.qcodes-contrib-drivers.dist: log was empty
- python311Packages.qcodes.dist: plain log <https://termbin.com/gzkj>
- python312Packages.arviz: log was empty
- python312Packages.arviz.dist: log was empty
- python312Packages.bsuite: log was empty
- python312Packages.bsuite.dist: log was empty
- python312Packages.corner: log was empty
- python312Packages.corner.dist: log was empty
- python312Packages.plotnine: plain log <https://termbin.com/4zwh>
- python312Packages.plotnine.dist: plain log <https://termbin.com/9nwm>
- python312Packages.wrf-python.dist: plain log <https://termbin.com/bjfu>

145 packages built:

- ants
- bicgl
- bicpl
- cdo
- conglomerate
- ebtks
- eccodes
- gdal (python312Packages.gdal)
- gnudatalanguage
- haskellPackages.hgdal
- haskellPackages.hgdal.doc
- inormalize
- libminc
- mapcache
- mapnik
- mapproxy
- mapproxy.dist
- mapserver
- minc_tools
- minc_widgets
- n3
- ncview
- netcdf
- netcdf-mpi
- netcdffortran
- oobicpl
- openorienteering-mapper
- pdal
- perl536Packages.Tirex
- perl536Packages.Tirex.devdoc
- perl538Packages.Tirex
- perl538Packages.Tirex.devdoc
- python311Packages.boltztrap2
- python311Packages.boltztrap2.dist
- python311Packages.cartopy
- python311Packages.cartopy.dist
- python311Packages.datashader
- python311Packages.datashader.dist
- python311Packages.django-bootstrap4
- python311Packages.django-bootstrap4.dist
- python311Packages.django-bootstrap5
- python311Packages.django-bootstrap5.dist
- python311Packages.eccodes
- python311Packages.fiona
- python311Packages.fiona.dist
- python311Packages.folium
- python311Packages.folium.dist
- python311Packages.gdal
- python311Packages.geodatasets
- python311Packages.geodatasets.dist
- python311Packages.geopandas
- python311Packages.geopandas.dist
- python311Packages.gstools
- python311Packages.gstools.dist
- python311Packages.h5netcdf
- python311Packages.h5netcdf.dist
- python311Packages.inequality
- python311Packages.inequality.dist
- python311Packages.libpysal
- python311Packages.libpysal.dist
- python311Packages.mapclassify
- python311Packages.mapclassify.dist
- python311Packages.meshio
- python311Packages.meshio.dist
- python311Packages.momepy
- python311Packages.momepy.dist
- python311Packages.morecantile
- python311Packages.morecantile.dist
- python311Packages.netcdf4
- python311Packages.netcdf4.dist
- python311Packages.osmnx
- python311Packages.osmnx.dist
- python311Packages.pyogrio
- python311Packages.pyogrio.dist
- python311Packages.python-mapnik
- python311Packages.python-mapnik.dist
- python311Packages.rasterio
- python311Packages.rasterio.dist
- python311Packages.rio-tiler
- python311Packages.rio-tiler.dist
- python311Packages.rioxarray
- python311Packages.rioxarray.dist
- python311Packages.sfepy
- python311Packages.sfepy.dist
- python311Packages.wktutils
- python311Packages.wktutils.dist
- python311Packages.wrf-python
- python311Packages.wrf-python.dist
- python312Packages.boltztrap2
- python312Packages.boltztrap2.dist
- python312Packages.cartopy
- python312Packages.cartopy.dist
- python312Packages.django-bootstrap4
- python312Packages.django-bootstrap4.dist
- python312Packages.django-bootstrap5
- python312Packages.django-bootstrap5.dist
- python312Packages.eccodes
- python312Packages.fiona
- python312Packages.fiona.dist
- python312Packages.folium
- python312Packages.folium.dist
- python312Packages.geodatasets
- python312Packages.geodatasets.dist
- python312Packages.geopandas
- python312Packages.geopandas.dist
- python312Packages.gstools
- python312Packages.gstools.dist
- python312Packages.h5netcdf
- python312Packages.h5netcdf.dist
- python312Packages.inequality
- python312Packages.inequality.dist
- python312Packages.libpysal
- python312Packages.libpysal.dist
- python312Packages.mapclassify
- python312Packages.mapclassify.dist
- python312Packages.meshio
- python312Packages.meshio.dist
- python312Packages.momepy
- python312Packages.momepy.dist
- python312Packages.morecantile
- python312Packages.morecantile.dist
- python312Packages.netcdf4
- python312Packages.netcdf4.dist
- python312Packages.osmnx
- python312Packages.osmnx.dist
- python312Packages.pyogrio
- python312Packages.pyogrio.dist
- python312Packages.python-mapnik
- python312Packages.python-mapnik.dist
- python312Packages.qcodes
- python312Packages.qcodes-contrib-drivers
- python312Packages.qcodes-contrib-drivers.dist
- python312Packages.qcodes.dist
- python312Packages.rasterio
- python312Packages.rasterio.dist
- python312Packages.rio-tiler
- python312Packages.rio-tiler.dist
- python312Packages.rioxarray
- python312Packages.rioxarray.dist
- python312Packages.sfepy
- python312Packages.sfepy.dist
- python312Packages.wktutils
- python312Packages.wktutils.dist
- saga
- t-rex

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

gdal:

got build log for '/nix/store/5dsz2dbx2a8w8hqdwphgzynkfjzq3qjm-gdal-3.9.1' from 'daemon'
When evaluating attribute ‘gdal’:
warning: unnecessary-parallel-building
Meson, CMake and qmake already set `enableParallelBuilding = true` by default so it is not necessary.

Near pkgs/development/libraries/gdal/default.nix:210:3:
```
    |
210 |   enableParallelBuilding = true;
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unnecessary-parallel-building.md

haskellPackages.hgdal.doc:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

haskellPackages.hgdal:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

got build log for '/nix/store/6rgl7llw3cag58sf5yr2x73iib4jz1gz-hgdal-1.0.0.1' from 'daemon'
When evaluating attribute ‘haskellPackages.hgdal’:
warning: build-tools-in-build-inputs
docbook_xml_dtd_43 is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/haskell-modules/generic-builder.nix:460:3:
```
    |
460 |   buildInputs = otherBuildInputs ++ optionals (!isLibrary) propagatedBuildInputs
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
warning: build-tools-in-build-inputs
docbook-xsl-nons is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/haskell-modules/generic-builder.nix:460:3:
```
    |
460 |   buildInputs = otherBuildInputs ++ optionals (!isLibrary) propagatedBuildInputs
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
warning: build-tools-in-build-inputs
getopt is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/haskell-modules/generic-builder.nix:460:3:
```
    |
460 |   buildInputs = otherBuildInputs ++ optionals (!isLibrary) propagatedBuildInputs
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
warning: build-tools-in-build-inputs
gnum4 is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/haskell-modules/generic-builder.nix:460:3:
```
    |
460 |   buildInputs = otherBuildInputs ++ optionals (!isLibrary) propagatedBuildInputs
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
warning: build-tools-in-build-inputs
gtk-doc is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/haskell-modules/generic-builder.nix:460:3:
```
    |
460 |   buildInputs = otherBuildInputs ++ optionals (!isLibrary) propagatedBuildInputs
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
warning: build-tools-in-build-inputs
which is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/haskell-modules/generic-builder.nix:460:3:
```
    |
460 |   buildInputs = otherBuildInputs ++ optionals (!isLibrary) propagatedBuildInputs
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/haskell-modules/generic-builder.nix:847:3:
```
    |
847 |   meta = { inherit homepage license platforms; }
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

netcdffortran:

got build log for '/nix/store/1raamzh5l2l52jmviji97g0is3fklpki-netcdf-fortran-4.4.5' from 'daemon'
When evaluating attribute ‘netcdffortran’:
warning: attribute-typo
A likely typo in the `FFLAGS` argument was found, did you mean `CFLAGS` or `FCFLAGS`?

Near pkgs/development/libraries/netcdf-fortran/default.nix:26:3:
```
   |
26 |   FFLAGS = [ "-std=legacy" ];
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/attribute-typo.md
warning: environment-variables-go-to-env
Environment variable `FCFLAGS` should be moved to `env` attribute rather than being passed directly to ‘stdenv.mkDerivation’.

Near pkgs/development/libraries/netcdf-fortran/default.nix:27:3:
```
   |
27 |   FCFLAGS = [ "-std=legacy" ];
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/environment-variables-go-to-env.md

netcdf:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

got build log for '/nix/store/lq2622aigvm00q35w74j1psr711id5k7-netcdf-4.9.2' from 'daemon'
When evaluating attribute ‘netcdf’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/netcdf/default.nix:84:3:
```
   |
84 |   meta = {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

netcdf-mpi:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

got build log for '/nix/store/56kad08qm6cjp4sg7vwibap7scgi8455-netcdf-mpi-4.9.2' from 'daemon'
When evaluating attribute ‘netcdf-mpi’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/netcdf/default.nix:84:3:
```
   |
84 |   meta = {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python311Packages.boltztrap2.dist:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

got build log for '/nix/store/r6bjdjj60pnq7anymj6x94v1hl5n1r6r-python3.11-boltztrap2-24.1.1-dist' from 'daemon'
When evaluating attribute ‘python311Packages.boltztrap2.dist’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/boltztrap2/default.nix:63:5:
```
   |
63 |     maintainers = [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python311Packages.boltztrap2:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

got build log for '/nix/store/23pprr1pqi5izwhqxrz0f80jhys7dhk4-python3.11-boltztrap2-24.1.1' from 'daemon'
When evaluating attribute ‘python311Packages.boltztrap2’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/boltztrap2/default.nix:63:5:
```
   |
63 |     maintainers = [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python311Packages.datashader.dist:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/datashader/default.nix:99:5:
```
   |
99 |     maintainers = [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python311Packages.datashader:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/datashader/default.nix:99:5:
```
   |
99 |     maintainers = [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python311Packages.h5netcdf.dist:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

got build log for '/nix/store/5kmlncaib4342ph0xzsr36ll9lrh2qm9-python3.11-h5netcdf-1.3.0-dist' from 'daemon'
When evaluating attribute ‘python311Packages.h5netcdf.dist’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/h5netcdf/default.nix:46:5:
```
   |
46 |     maintainers = [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python311Packages.h5netcdf:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

got build log for '/nix/store/nvrm6p38d9pz8qb77vxxrb749r076gnf-python3.11-h5netcdf-1.3.0' from 'daemon'
When evaluating attribute ‘python311Packages.h5netcdf’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/h5netcdf/default.nix:46:5:
```
   |
46 |     maintainers = [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python311Packages.netcdf4.dist:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

got build log for '/nix/store/g0dh3aw2698y96dffr76hi7pfjzgg6vi-python3.11-netcdf4-1.6.5-dist' from 'daemon'
When evaluating attribute ‘python311Packages.netcdf4.dist’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/netcdf4/default.nix:73:5:
```
   |
73 |     maintainers = [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python311Packages.netcdf4:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

got build log for '/nix/store/xdjm1v8fv90i97549b8vvmdphd6b1r4m-python3.11-netcdf4-1.6.5' from 'daemon'
When evaluating attribute ‘python311Packages.netcdf4’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/netcdf4/default.nix:73:5:
```
   |
73 |     maintainers = [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python311Packages.python-mapnik.dist:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

got build log for '/nix/store/8wrxaah1vbrxh9n6bd8yardc711gcr4m-python3.11-python-mapnik-3.0.16-unstable-2024-02-22-dist' from 'daemon'
When evaluating attribute ‘python311Packages.python-mapnik.dist’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/python-mapnik/default.nix:132:5:
```
    |
132 |     maintainers = [ ];
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python311Packages.python-mapnik:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

got build log for '/nix/store/77lvh5vsny6jbli6m8x3xg4vqsap7q0j-python3.11-python-mapnik-3.0.16-unstable-2024-02-22' from 'daemon'
When evaluating attribute ‘python311Packages.python-mapnik’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/python-mapnik/default.nix:132:5:
```
    |
132 |     maintainers = [ ];
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python312Packages.boltztrap2.dist:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

got build log for '/nix/store/98sg38dk427vzlk2jj33bmil2h558v64-python3.12-boltztrap2-24.1.1-dist' from 'daemon'
When evaluating attribute ‘python312Packages.boltztrap2.dist’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/boltztrap2/default.nix:63:5:
```
   |
63 |     maintainers = [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python312Packages.boltztrap2:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

got build log for '/nix/store/n9jjmb99301slaakvhqbk3jfcff04n2w-python3.12-boltztrap2-24.1.1' from 'daemon'
When evaluating attribute ‘python312Packages.boltztrap2’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/boltztrap2/default.nix:63:5:
```
   |
63 |     maintainers = [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python312Packages.h5netcdf.dist:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

got build log for '/nix/store/ji9vkrc8wjlfsl8vwh7w6xcf40k3a4mq-python3.12-h5netcdf-1.3.0-dist' from 'daemon'
When evaluating attribute ‘python312Packages.h5netcdf.dist’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/h5netcdf/default.nix:46:5:
```
   |
46 |     maintainers = [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python312Packages.h5netcdf:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

got build log for '/nix/store/irg2a9x8i9rqm8mq48jbg6q8y0i8ciqv-python3.12-h5netcdf-1.3.0' from 'daemon'
When evaluating attribute ‘python312Packages.h5netcdf’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/h5netcdf/default.nix:46:5:
```
   |
46 |     maintainers = [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python312Packages.netcdf4.dist:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

got build log for '/nix/store/d2mv1hqmy8r9c2ysnl9vrkw1q7ahpfb4-python3.12-netcdf4-1.6.5-dist' from 'daemon'
When evaluating attribute ‘python312Packages.netcdf4.dist’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/netcdf4/default.nix:73:5:
```
   |
73 |     maintainers = [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python312Packages.netcdf4:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

got build log for '/nix/store/0mv2ba9kvqnzmhycvmlxn9i4hdsn4w1s-python3.12-netcdf4-1.6.5' from 'daemon'
When evaluating attribute ‘python312Packages.netcdf4’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/netcdf4/default.nix:73:5:
```
   |
73 |     maintainers = [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python312Packages.python-mapnik.dist:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/python-mapnik/default.nix:132:5:
```
    |
132 |     maintainers = [ ];
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python312Packages.python-mapnik:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/python-mapnik/default.nix:132:5:
```
    |
132 |     maintainers = [ ];
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

t-rex:

warning: environment-variables-go-to-env
Environment variable `PKG_CONFIG_ALLOW_CROSS` should be moved to `env` attribute rather than being passed directly to ‘stdenv.mkDerivation’.

Near pkgs/build-support/rust/build-rust-package/default.nix:135:3:
```
    |
135 |   PKG_CONFIG_ALLOW_CROSS =
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/environment-variables-go-to-env.md
