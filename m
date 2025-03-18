From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] geos: 3.13.0 -> 3.13.1
Date: Tue, 18 Mar 2025 07:35:25 +0000
Message-ID: <386824.c2731959624@nixpkgs.nixlore.dev>
In-Reply-To: <386824@nixpkgs.nixlore.dev>
References: <386824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386824#issuecomment-2731959624
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 386824`

---
### `x86_64-linux`

  :fast_forward: 28 packages marked as broken and skipped:

- chatgpt-retrieval-plugin
- chatgpt-retrieval-plugin.dist
- cura
- froide
- froide.dist
- khoj
- khoj.dist
- python312Packages.froide
- python312Packages.froide.dist
- python312Packages.rio-tiler
- python312Packages.rio-tiler.dist
- python312Packages.uranium
- python312Packages.worldengine
- python312Packages.worldengine.dist
- python312Packages.wrf-python
- python312Packages.wrf-python.dist
- python313Packages.rio-tiler
- python313Packages.rio-tiler.dist
- python313Packages.uranium
- python313Packages.worldengine
- python313Packages.worldengine.dist
- python313Packages.wrf-python
- python313Packages.wrf-python.dist
- python313Packages.ydata-profiling
- python313Packages.ydata-profiling.dist
- t-rex
- worldengine-cli
- worldengine-cli.dist

  :x: 17 packages failed to build:

- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- python312Packages.glueviz
- python312Packages.glueviz.dist
- python312Packages.labelbox
- python312Packages.labelbox.dist
- python312Packages.opensfm
- python312Packages.opensfm.dist
- python312Packages.ydata-profiling
- python312Packages.ydata-profiling.dist
- python313Packages.glueviz
- python313Packages.glueviz.dist
- python313Packages.labelbox
- python313Packages.labelbox.dist
- python313Packages.opensfm
- python313Packages.opensfm.dist
- python313Packages.pytest-postgresql
- python313Packages.pytest-postgresql.dist

  :white_check_mark: 402 packages built:

- authentik
- azure-cli-extensions.rdbms-connect
- azure-cli-extensions.rdbms-connect.dist
- cloudcompare
- docling (python312Packages.docling)
- docling.dist (python312Packages.docling.dist)
- easyocr (python312Packages.easyocr)
- easyocr.dist (python312Packages.easyocr.dist)
- entwine
- gdal (python312Packages.gdal)
- gdalMinimal
- geos
- glitchtip
- gmt
- gplates
- grass
- harlequin
- harlequin.dist
- haskellPackages.hgdal
- haskellPackages.hgdal.doc
- haskellPackages.hgeos
- haskellPackages.hgeos.data
- haskellPackages.hgeos.doc
- imposm
- inkscape-extensions.inkstitch
- kicadAddons.kikit
- kicadAddons.kikit-library
- kikit
- kikit.dist
- librasterlite2
- librttopo
- librttopo.dev
- libspatialite
- libspatialite.dev
- litestar (python312Packages.litestar)
- litestar.dist (python312Packages.litestar.dist)
- mapcache
- mapnik
- mapproxy
- mapproxy.dist
- mapserver
- merkaartor
- mokuro
- mokuro.dist
- mysql-workbench
- netbox (netbox_4_2)
- netbox_4_1
- nominatim
- octavePackages.mapping
- open-webui
- open-webui.dist
- openorienteering-mapper
- osm2pgsql
- osmscout-server
- otb
- overturemaps
- overturemaps.dist
- owocr
- owocr.dist
- paperless-ngx
- paraview
- pdal
- perl538Packages.Tirex
- perl538Packages.Tirex.devdoc
- perl540Packages.Tirex
- perl540Packages.Tirex.devdoc
- pgadmin4
- pgadmin4-desktopmode
- pgadmin4-desktopmode.dist
- pgadmin4.dist
- pgcli (python312Packages.pgcli)
- pgcli.dist (python312Packages.pgcli.dist)
- postgresql13JitPackages.postgis
- postgresql13JitPackages.postgis.doc
- postgresql13Packages.postgis
- postgresql13Packages.postgis.doc
- postgresql14JitPackages.postgis
- postgresql14JitPackages.postgis.doc
- postgresql14Packages.postgis
- postgresql14Packages.postgis.doc
- postgresql15JitPackages.postgis
- postgresql15JitPackages.postgis.doc
- postgresql15Packages.postgis
- postgresql15Packages.postgis.doc
- postgresql16JitPackages.postgis
- postgresql16JitPackages.postgis.doc
- postgresql16Packages.postgis
- postgresql16Packages.postgis.doc
- postgresqlJitPackages.postgis (postgresql17JitPackages.postgis)
- postgresqlJitPackages.postgis.doc (postgresql17JitPackages.postgis.doc)
- postgresqlPackages.postgis (postgresql17Packages.postgis)
- postgresqlPackages.postgis.doc (postgresql17Packages.postgis.doc)
- private-gpt
- private-gpt.dist
- python312Packages.aplpy
- python312Packages.aplpy.dist
- python312Packages.asf-search
- python312Packages.asf-search.dist
- python312Packages.avwx-engine
- python312Packages.avwx-engine.dist
- python312Packages.basemap
- python312Packages.basemap.dist
- python312Packages.bsuite
- python312Packages.bsuite.dist
- python312Packages.cartopy
- python312Packages.cartopy.dist
- python312Packages.cf-xarray
- python312Packages.cf-xarray.dist
- python312Packages.django-bootstrap4
- python312Packages.django-bootstrap4.dist
- python312Packages.django-bootstrap5
- python312Packages.django-bootstrap5.dist
- python312Packages.django-pgactivity
- python312Packages.django-pgactivity.dist
- python312Packages.django-pglock
- python312Packages.django-pglock.dist
- python312Packages.django-tenants
- python312Packages.django-tenants.dist
- python312Packages.drf-extra-fields
- python312Packages.drf-extra-fields.dist
- python312Packages.fiona
- python312Packages.fiona.dist
- python312Packages.flask-admin
- python312Packages.flask-admin.dist
- python312Packages.folium
- python312Packages.folium.dist
- python312Packages.gdsfactory
- python312Packages.gdsfactory.dist
- python312Packages.geoalchemy2
- python312Packages.geoalchemy2.dist
- python312Packages.geoarrow-pandas
- python312Packages.geoarrow-pandas.dist
- python312Packages.geoarrow-pyarrow
- python312Packages.geoarrow-pyarrow.dist
- python312Packages.geodatasets
- python312Packages.geodatasets.dist
- python312Packages.geopandas
- python312Packages.geopandas.dist
- python312Packages.geoparquet
- python312Packages.geoparquet.dist
- python312Packages.harlequin-postgres
- python312Packages.harlequin-postgres.dist
- python312Packages.ifcopenshell
- python312Packages.inequality
- python312Packages.inequality.dist
- python312Packages.langgraph
- python312Packages.langgraph-checkpoint-postgres
- python312Packages.langgraph-checkpoint-postgres.dist
- python312Packages.langgraph.dist
- python312Packages.libpysal
- python312Packages.libpysal.dist
- python312Packages.lida
- python312Packages.lida.dist
- python312Packages.llama-index-vector-stores-postgres
- python312Packages.llama-index-vector-stores-postgres.dist
- python312Packages.mapclassify
- python312Packages.mapclassify.dist
- python312Packages.matplotlib-venn
- python312Packages.matplotlib-venn.dist
- python312Packages.mayim
- python312Packages.mayim.dist
- python312Packages.momepy
- python312Packages.momepy.dist
- python312Packages.morecantile
- python312Packages.morecantile.dist
- python312Packages.msticpy
- python312Packages.msticpy.dist
- python312Packages.netbox-bgp
- python312Packages.netbox-bgp.dist
- python312Packages.netbox-documents
- python312Packages.netbox-documents.dist
- python312Packages.netbox-floorplan-plugin
- python312Packages.netbox-floorplan-plugin.dist
- python312Packages.netbox-interface-synchronization
- python312Packages.netbox-interface-synchronization.dist
- python312Packages.netbox-napalm-plugin
- python312Packages.netbox-napalm-plugin.dist
- python312Packages.netbox-plugin-prometheus-sd
- python312Packages.netbox-plugin-prometheus-sd.dist
- python312Packages.netbox-qrcode
- python312Packages.netbox-qrcode.dist
- python312Packages.netbox-reorder-rack
- python312Packages.netbox-reorder-rack.dist
- python312Packages.netbox-routing
- python312Packages.netbox-routing.dist
- python312Packages.netbox-topology-views
- python312Packages.netbox-topology-views.dist
- python312Packages.odc-geo
- python312Packages.odc-geo.dist
- python312Packages.odc-stac
- python312Packages.odc-stac.dist
- python312Packages.osmnx
- python312Packages.osmnx.dist
- python312Packages.pandera
- python312Packages.pandera.dist
- python312Packages.pgspecial
- python312Packages.pgspecial.dist
- python312Packages.pgvector
- python312Packages.pgvector.dist
- python312Packages.plotnine
- python312Packages.plotnine.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist
- python312Packages.psycopg
- python312Packages.psycopg.dist
- python312Packages.psycopg.doc
- python312Packages.pvextractor
- python312Packages.pvextractor.dist
- python312Packages.pygmt
- python312Packages.pygmt.dist
- python312Packages.pyogrio
- python312Packages.pyogrio.dist
- python312Packages.pyosmium
- python312Packages.pyosmium.dist
- python312Packages.pyproj
- python312Packages.pyproj.dist
- python312Packages.pytest-postgresql
- python312Packages.pytest-postgresql.dist
- python312Packages.python-mapnik
- python312Packages.python-mapnik.dist
- python312Packages.qcodes
- python312Packages.qcodes-contrib-drivers
- python312Packages.qcodes-contrib-drivers.dist
- python312Packages.qcodes.dist
- python312Packages.rapidocr-onnxruntime
- python312Packages.rapidocr-onnxruntime.dist
- python312Packages.rasterio
- python312Packages.rasterio.dist
- python312Packages.rioxarray
- python312Packages.rioxarray.dist
- python312Packages.shapely
- python312Packages.shapely.dist
- python312Packages.shimmy
- python312Packages.shimmy.dist
- python312Packages.spectral-cube
- python312Packages.spectral-cube.dist
- python312Packages.txtai
- python312Packages.txtai.dist
- python312Packages.visions
- python312Packages.visions.dist
- python312Packages.weaviate-client
- python312Packages.weaviate-client.dist
- python312Packages.wktutils
- python312Packages.wktutils.dist
- python313Packages.aplpy
- python313Packages.aplpy.dist
- python313Packages.asf-search
- python313Packages.asf-search.dist
- python313Packages.avwx-engine
- python313Packages.avwx-engine.dist
- python313Packages.basemap
- python313Packages.basemap.dist
- python313Packages.bsuite
- python313Packages.bsuite.dist
- python313Packages.cartopy
- python313Packages.cartopy.dist
- python313Packages.cf-xarray
- python313Packages.cf-xarray.dist
- python313Packages.django-bootstrap4
- python313Packages.django-bootstrap4.dist
- python313Packages.django-bootstrap5
- python313Packages.django-bootstrap5.dist
- python313Packages.django-pgactivity
- python313Packages.django-pgactivity.dist
- python313Packages.django-pglock
- python313Packages.django-pglock.dist
- python313Packages.django-tenants
- python313Packages.django-tenants.dist
- python313Packages.docling
- python313Packages.docling.dist
- python313Packages.drf-extra-fields
- python313Packages.drf-extra-fields.dist
- python313Packages.easyocr
- python313Packages.easyocr.dist
- python313Packages.fiona
- python313Packages.fiona.dist
- python313Packages.flask-admin
- python313Packages.flask-admin.dist
- python313Packages.folium
- python313Packages.folium.dist
- python313Packages.gdal
- python313Packages.gdsfactory
- python313Packages.gdsfactory.dist
- python313Packages.geoalchemy2
- python313Packages.geoalchemy2.dist
- python313Packages.geoarrow-pandas
- python313Packages.geoarrow-pandas.dist
- python313Packages.geoarrow-pyarrow
- python313Packages.geoarrow-pyarrow.dist
- python313Packages.geodatasets
- python313Packages.geodatasets.dist
- python313Packages.geopandas
- python313Packages.geopandas.dist
- python313Packages.geoparquet
- python313Packages.geoparquet.dist
- python313Packages.harlequin-postgres
- python313Packages.harlequin-postgres.dist
- python313Packages.ifcopenshell
- python313Packages.inequality
- python313Packages.inequality.dist
- python313Packages.langgraph-checkpoint-postgres
- python313Packages.langgraph-checkpoint-postgres.dist
- python313Packages.libpysal
- python313Packages.libpysal.dist
- python313Packages.lida
- python313Packages.lida.dist
- python313Packages.litestar
- python313Packages.litestar.dist
- python313Packages.mapclassify
- python313Packages.mapclassify.dist
- python313Packages.matplotlib-venn
- python313Packages.matplotlib-venn.dist
- python313Packages.mayim
- python313Packages.mayim.dist
- python313Packages.momepy
- python313Packages.momepy.dist
- python313Packages.morecantile
- python313Packages.morecantile.dist
- python313Packages.msticpy
- python313Packages.msticpy.dist
- python313Packages.netbox-bgp
- python313Packages.netbox-bgp.dist
- python313Packages.netbox-documents
- python313Packages.netbox-documents.dist
- python313Packages.netbox-interface-synchronization
- python313Packages.netbox-interface-synchronization.dist
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-plugin-prometheus-sd.dist
- python313Packages.netbox-qrcode
- python313Packages.netbox-qrcode.dist
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-reorder-rack.dist
- python313Packages.netbox-routing
- python313Packages.netbox-routing.dist
- python313Packages.odc-geo
- python313Packages.odc-geo.dist
- python313Packages.odc-stac
- python313Packages.odc-stac.dist
- python313Packages.osmnx
- python313Packages.osmnx.dist
- python313Packages.pandera
- python313Packages.pandera.dist
- python313Packages.pgcli
- python313Packages.pgcli.dist
- python313Packages.pgspecial
- python313Packages.pgspecial.dist
- python313Packages.pgvector
- python313Packages.pgvector.dist
- python313Packages.plotnine
- python313Packages.plotnine.dist
- python313Packages.psycopg
- python313Packages.psycopg.dist
- python313Packages.psycopg.doc
- python313Packages.pvextractor
- python313Packages.pvextractor.dist
- python313Packages.pygmt
- python313Packages.pygmt.dist
- python313Packages.pyogrio
- python313Packages.pyogrio.dist
- python313Packages.pyosmium
- python313Packages.pyosmium.dist
- python313Packages.pyproj
- python313Packages.pyproj.dist
- python313Packages.python-mapnik
- python313Packages.python-mapnik.dist
- python313Packages.qcodes
- python313Packages.qcodes-contrib-drivers
- python313Packages.qcodes-contrib-drivers.dist
- python313Packages.qcodes.dist
- python313Packages.rapidocr-onnxruntime
- python313Packages.rapidocr-onnxruntime.dist
- python313Packages.rasterio
- python313Packages.rasterio.dist
- python313Packages.rioxarray
- python313Packages.rioxarray.dist
- python313Packages.shapely
- python313Packages.shapely.dist
- python313Packages.spectral-cube
- python313Packages.spectral-cube.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- python313Packages.visions
- python313Packages.visions.dist
- python313Packages.weaviate-client
- python313Packages.weaviate-client.dist
- python313Packages.wktutils
- python313Packages.wktutils.dist
- pytrainer
- pytrainer.dist
- qgis
- qgis-ltr
- qmapshack
- saga
- spatialite-gui
- spatialite-tools
- sumo
- survex
- therion
- tunnelx
- udig
- valhalla
- vpv

### Hydra build status for failed packages
### PLATFORM: x86_64-linux

| PACKAGE                                            | STATUS               | URL                                                                              |
| --------------------                               | -------------------- | --------------------                                                             |
| apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile) | No data              | https://hydra.nixos.org/job/nixpkgs/trunk/apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile).x86_64-linux/all |
| python312Packages.glueviz                          | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/python312Packages.glueviz.x86_64-linux/all |
| python312Packages.glueviz.dist                     | No data              | https://hydra.nixos.org/job/nixpkgs/trunk/python312Packages.glueviz.dist.x86_64-linux/all |
| python312Packages.labelbox                         | Failed               | https://hydra.nixos.org/job/nixpkgs/trunk/python312Packages.labelbox.x86_64-linux/all |
| python312Packages.labelbox.dist                    | No data              | https://hydra.nixos.org/job/nixpkgs/trunk/python312Packages.labelbox.dist.x86_64-linux/all |
| python312Packages.opensfm                          | Failed               | https://hydra.nixos.org/job/nixpkgs/trunk/python312Packages.opensfm.x86_64-linux/all |
| python312Packages.opensfm.dist                     | No data              | https://hydra.nixos.org/job/nixpkgs/trunk/python312Packages.opensfm.dist.x86_64-linux/all |
| python312Packages.ydata-profiling                  | Failed               | https://hydra.nixos.org/job/nixpkgs/trunk/python312Packages.ydata-profiling.x86_64-linux/all |
| python312Packages.ydata-profiling.dist             | No data              | https://hydra.nixos.org/job/nixpkgs/trunk/python312Packages.ydata-profiling.dist.x86_64-linux/all |
| python313Packages.glueviz                          | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.glueviz.x86_64-linux/all |
| python313Packages.glueviz.dist                     | No data              | https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.glueviz.dist.x86_64-linux/all |
| python313Packages.labelbox                         | Failed               | https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.labelbox.x86_64-linux/all |
| python313Packages.labelbox.dist                    | No data              | https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.labelbox.dist.x86_64-linux/all |
| python313Packages.opensfm                          | Failed               | https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.opensfm.x86_64-linux/all |
| python313Packages.opensfm.dist                     | No data              | https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.opensfm.dist.x86_64-linux/all |
| python313Packages.pytest-postgresql                | Dependency failed    | https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.pytest-postgresql.x86_64-linux/all |
| python313Packages.pytest-postgresql.dist           | No data              | https://hydra.nixos.org/job/nixpkgs/trunk/python313Packages.pytest-postgresql.dist.x86_64-linux/all |
|                                                    | No data              | https://hydra.nixos.org/job/nixpkgs/trunk/.x86_64-linux/all                      |
