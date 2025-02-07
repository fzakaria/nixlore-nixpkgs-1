From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.picologging: fix build; python313Packages.psycopg: 3.2.3 -> 3.2.4 ; litestar: build for all python version
Date: Fri, 07 Feb 2025 14:24:56 +0000
Message-ID: <374977.c2643077150@nixpkgs.nixlore.dev>
In-Reply-To: <374977@nixpkgs.nixlore.dev>
References: <374977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374977#issuecomment-2643077150
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# [nixpkgs-reviewd](https://github.com/Bot-wxt1221/nixpkgs-reviewd) workflow finished

**Status and logs**: https://github.com/Bot-wxt1221/nixpkgs-reviewd/actions/runs/13197767644

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 374977`

---
### `aarch64-darwin`

  :fast_forward: 4 packages marked as broken and skipped:

- chatgpt-retrieval-plugin
- chatgpt-retrieval-plugin.dist
- khoj
- khoj.dist

  :x: 19 packages failed to build:

- harlequin
- harlequin.dist
- open-webui
- open-webui.dist
- paperless-ngx
- pgadmin4
- pgadmin4-desktopmode
- pgadmin4-desktopmode.dist
- pgadmin4.dist
- private-gpt
- private-gpt.dist
- python312Packages.llama-index-vector-stores-postgres
- python312Packages.llama-index-vector-stores-postgres.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist
- python312Packages.txtai
- python312Packages.txtai.dist
- python313Packages.txtai
- python313Packages.txtai.dist

  :white_check_mark: 87 packages built:

- azure-cli-extensions.rdbms-connect
- azure-cli-extensions.rdbms-connect.dist
- litestar (python312Packages.litestar)
- litestar.dist (python312Packages.litestar.dist)
- netbox
- pgcli (python312Packages.pgcli)
- pgcli.dist (python312Packages.pgcli.dist)
- python312Packages.django-pgactivity
- python312Packages.django-pgactivity.dist
- python312Packages.django-pglock
- python312Packages.django-pglock.dist
- python312Packages.django-tenants
- python312Packages.django-tenants.dist
- python312Packages.harlequin-postgres
- python312Packages.harlequin-postgres.dist
- python312Packages.langgraph-checkpoint-postgres
- python312Packages.langgraph-checkpoint-postgres.dist
- python312Packages.mayim
- python312Packages.mayim.dist
- python312Packages.netbox-bgp
- python312Packages.netbox-bgp.dist
- python312Packages.netbox-documents
- python312Packages.netbox-documents.dist
- python312Packages.netbox-floorplan-plugin
- python312Packages.netbox-floorplan-plugin.dist
- python312Packages.netbox-plugin-prometheus-sd
- python312Packages.netbox-plugin-prometheus-sd.dist
- python312Packages.netbox-reorder-rack
- python312Packages.netbox-reorder-rack.dist
- python312Packages.pgspecial
- python312Packages.pgspecial.dist
- python312Packages.pgvector
- python312Packages.pgvector.dist
- python312Packages.picologging
- python312Packages.picologging.dist
- python312Packages.psycopg
- python312Packages.psycopg-c
- python312Packages.psycopg-c.dist
- python312Packages.psycopg-pool
- python312Packages.psycopg-pool.dist
- python312Packages.psycopg.dist
- python312Packages.psycopg.doc
- python312Packages.pytest-postgresql
- python312Packages.pytest-postgresql.dist
- python312Packages.weaviate-client
- python312Packages.weaviate-client.dist
- python313Packages.django-pgactivity
- python313Packages.django-pgactivity.dist
- python313Packages.django-pglock
- python313Packages.django-pglock.dist
- python313Packages.django-tenants
- python313Packages.django-tenants.dist
- python313Packages.harlequin-postgres
- python313Packages.harlequin-postgres.dist
- python313Packages.langgraph-checkpoint-postgres
- python313Packages.langgraph-checkpoint-postgres.dist
- python313Packages.litestar
- python313Packages.litestar.dist
- python313Packages.mayim
- python313Packages.mayim.dist
- python313Packages.netbox-bgp
- python313Packages.netbox-bgp.dist
- python313Packages.netbox-documents
- python313Packages.netbox-documents.dist
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-plugin-prometheus-sd.dist
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-reorder-rack.dist
- python313Packages.pgcli
- python313Packages.pgcli.dist
- python313Packages.pgspecial
- python313Packages.pgspecial.dist
- python313Packages.pgvector
- python313Packages.pgvector.dist
- python313Packages.picologging
- python313Packages.picologging.dist
- python313Packages.psycopg
- python313Packages.psycopg-c
- python313Packages.psycopg-c.dist
- python313Packages.psycopg-pool
- python313Packages.psycopg-pool.dist
- python313Packages.psycopg.dist
- python313Packages.psycopg.doc
- python313Packages.pytest-postgresql
- python313Packages.pytest-postgresql.dist
- python313Packages.weaviate-client
- python313Packages.weaviate-client.dist

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 374977`

---
### `x86_64-darwin`

  :fast_forward: 4 packages marked as broken and skipped:

- chatgpt-retrieval-plugin
- chatgpt-retrieval-plugin.dist
- khoj
- khoj.dist

  :x: 39 packages failed to build:

- harlequin
- harlequin.dist
- netbox
- open-webui
- open-webui.dist
- paperless-ngx
- pgadmin4
- pgadmin4-desktopmode
- pgadmin4-desktopmode.dist
- pgadmin4.dist
- private-gpt
- private-gpt.dist
- python312Packages.llama-index-vector-stores-postgres
- python312Packages.llama-index-vector-stores-postgres.dist
- python312Packages.netbox-bgp
- python312Packages.netbox-bgp.dist
- python312Packages.netbox-documents
- python312Packages.netbox-documents.dist
- python312Packages.netbox-floorplan-plugin
- python312Packages.netbox-floorplan-plugin.dist
- python312Packages.netbox-plugin-prometheus-sd
- python312Packages.netbox-plugin-prometheus-sd.dist
- python312Packages.netbox-reorder-rack
- python312Packages.netbox-reorder-rack.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist
- python312Packages.txtai
- python312Packages.txtai.dist
- python313Packages.netbox-bgp
- python313Packages.netbox-bgp.dist
- python313Packages.netbox-documents
- python313Packages.netbox-documents.dist
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-plugin-prometheus-sd.dist
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-reorder-rack.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- spatialite_tools

  :white_check_mark: 69 packages built:

- azure-cli-extensions.rdbms-connect
- azure-cli-extensions.rdbms-connect.dist
- litestar (python312Packages.litestar)
- litestar.dist (python312Packages.litestar.dist)
- pgcli (python312Packages.pgcli)
- pgcli.dist (python312Packages.pgcli.dist)
- python312Packages.django-pgactivity
- python312Packages.django-pgactivity.dist
- python312Packages.django-pglock
- python312Packages.django-pglock.dist
- python312Packages.django-tenants
- python312Packages.django-tenants.dist
- python312Packages.harlequin-postgres
- python312Packages.harlequin-postgres.dist
- python312Packages.langgraph-checkpoint-postgres
- python312Packages.langgraph-checkpoint-postgres.dist
- python312Packages.mayim
- python312Packages.mayim.dist
- python312Packages.pgspecial
- python312Packages.pgspecial.dist
- python312Packages.pgvector
- python312Packages.pgvector.dist
- python312Packages.picologging
- python312Packages.picologging.dist
- python312Packages.psycopg
- python312Packages.psycopg-c
- python312Packages.psycopg-c.dist
- python312Packages.psycopg-pool
- python312Packages.psycopg-pool.dist
- python312Packages.psycopg.dist
- python312Packages.psycopg.doc
- python312Packages.pytest-postgresql
- python312Packages.pytest-postgresql.dist
- python312Packages.weaviate-client
- python312Packages.weaviate-client.dist
- python313Packages.django-pgactivity
- python313Packages.django-pgactivity.dist
- python313Packages.django-pglock
- python313Packages.django-pglock.dist
- python313Packages.django-tenants
- python313Packages.django-tenants.dist
- python313Packages.harlequin-postgres
- python313Packages.harlequin-postgres.dist
- python313Packages.langgraph-checkpoint-postgres
- python313Packages.langgraph-checkpoint-postgres.dist
- python313Packages.litestar
- python313Packages.litestar.dist
- python313Packages.mayim
- python313Packages.mayim.dist
- python313Packages.pgcli
- python313Packages.pgcli.dist
- python313Packages.pgspecial
- python313Packages.pgspecial.dist
- python313Packages.pgvector
- python313Packages.pgvector.dist
- python313Packages.picologging
- python313Packages.picologging.dist
- python313Packages.psycopg
- python313Packages.psycopg-c
- python313Packages.psycopg-c.dist
- python313Packages.psycopg-pool
- python313Packages.psycopg-pool.dist
- python313Packages.psycopg.dist
- python313Packages.psycopg.doc
- python313Packages.pytest-postgresql
- python313Packages.pytest-postgresql.dist
- python313Packages.weaviate-client
- python313Packages.weaviate-client.dist
- wstunnel

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 374977`

---
### `x86_64-linux`

  :fast_forward: 6 packages marked as broken and skipped:

- chatgpt-retrieval-plugin
- chatgpt-retrieval-plugin.dist
- khoj
- khoj.dist
- python312Packages.shimmy
- python312Packages.shimmy.dist

  :x: 83 packages failed to build:

- authentik
- harlequin
- harlequin.dist
- open-webui
- open-webui.dist
- paperless-ngx
- private-gpt
- private-gpt.dist
- python312Packages.inequality
- python312Packages.inequality.dist
- python312Packages.langgraph
- python312Packages.langgraph.dist
- python312Packages.momepy
- python312Packages.momepy.dist
- python312Packages.pandera
- python312Packages.pandera.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist
- python312Packages.pytest-postgresql
- python312Packages.pytest-postgresql.dist
- python312Packages.txtai
- python312Packages.txtai.dist
- python313Packages.bsuite
- python313Packages.bsuite.dist
- python313Packages.django-pgactivity
- python313Packages.django-pgactivity.dist
- python313Packages.django-pglock
- python313Packages.django-pglock.dist
- python313Packages.django-tenants
- python313Packages.django-tenants.dist
- python313Packages.folium
- python313Packages.folium.dist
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
- python313Packages.inequality
- python313Packages.inequality.dist
- python313Packages.langgraph-checkpoint-postgres
- python313Packages.langgraph-checkpoint-postgres.dist
- python313Packages.libpysal
- python313Packages.libpysal.dist
- python313Packages.litestar
- python313Packages.litestar.dist
- python313Packages.mapclassify
- python313Packages.mapclassify.dist
- python313Packages.mayim
- python313Packages.mayim.dist
- python313Packages.momepy
- python313Packages.momepy.dist
- python313Packages.msticpy
- python313Packages.msticpy.dist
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
- python313Packages.pytest-postgresql
- python313Packages.pytest-postgresql.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- python313Packages.weaviate-client
- python313Packages.weaviate-client.dist
- python313Packages.wktutils
- python313Packages.wktutils.dist

  :white_check_mark: 102 packages built:

- azure-cli-extensions.rdbms-connect
- azure-cli-extensions.rdbms-connect.dist
- litestar (python312Packages.litestar)
- litestar.dist (python312Packages.litestar.dist)
- netbox
- pgadmin4
- pgadmin4-desktopmode
- pgadmin4-desktopmode.dist
- pgadmin4.dist
- pgcli (python312Packages.pgcli)
- pgcli.dist (python312Packages.pgcli.dist)
- python312Packages.bsuite
- python312Packages.bsuite.dist
- python312Packages.django-pgactivity
- python312Packages.django-pgactivity.dist
- python312Packages.django-pglock
- python312Packages.django-pglock.dist
- python312Packages.django-tenants
- python312Packages.django-tenants.dist
- python312Packages.folium
- python312Packages.folium.dist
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
- python312Packages.langgraph-checkpoint-postgres
- python312Packages.langgraph-checkpoint-postgres.dist
- python312Packages.libpysal
- python312Packages.libpysal.dist
- python312Packages.llama-index-vector-stores-postgres
- python312Packages.llama-index-vector-stores-postgres.dist
- python312Packages.mapclassify
- python312Packages.mapclassify.dist
- python312Packages.mayim
- python312Packages.mayim.dist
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
- python312Packages.netbox-topology-views
- python312Packages.netbox-topology-views.dist
- python312Packages.osmnx
- python312Packages.osmnx.dist
- python312Packages.pgspecial
- python312Packages.pgspecial.dist
- python312Packages.pgvector
- python312Packages.pgvector.dist
- python312Packages.picologging
- python312Packages.picologging.dist
- python312Packages.plotnine
- python312Packages.plotnine.dist
- python312Packages.psycopg
- python312Packages.psycopg-c
- python312Packages.psycopg-c.dist
- python312Packages.psycopg-pool
- python312Packages.psycopg-pool.dist
- python312Packages.psycopg.dist
- python312Packages.psycopg.doc
- python312Packages.weaviate-client
- python312Packages.weaviate-client.dist
- python312Packages.wktutils
- python312Packages.wktutils.dist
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
- python313Packages.picologging
- python313Packages.picologging.dist
- python313Packages.psycopg-c
- python313Packages.psycopg-c.dist
- python313Packages.psycopg-pool
- python313Packages.psycopg-pool.dist
