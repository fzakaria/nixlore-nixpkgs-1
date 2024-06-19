From: "NukaDuka" <NukaDuka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grafanaPlugins.grafana-oncall-app: 1.5.1 -> 1.7.1
Date: Wed, 19 Jun 2024 07:13:03 +0000
Message-ID: <320795.c2177922428@nixpkgs.nixlore.dev>
In-Reply-To: <320795@nixpkgs.nixlore.dev>
References: <320795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320795#issuecomment-2177922428
X-GitHub-Login: NukaDuka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Build result:
```
$ nix-build . -A grafanaPlugins
/nix/store/ngprkfpynqnqnrk3fqldm1sfwy61xag2-doitintl-bigquery-datasource-2.0.3
/nix/store/x9yjb67q9d7jxs84p25mgl0d55bvbgxi-grafadruid-druid-datasource-1.4.1
/nix/store/cgkgk8nrnqa60yg0nb0fsvzqpbmbch6f-grafana-clickhouse-datasource-3.3.0
/nix/store/wdy4dx5p6swhfzgnc2bw2wv5zzy1rz3s-grafana-clock-panel-2.1.3
/nix/store/4lmxhdfi7n80n85jr0m078mw2h0xaq70-grafana-oncall-app-1.7.1
/nix/store/qnq81rc4nhzmb3d4skh3rq11jdd5kvi9-grafana-piechart-panel-1.6.4
/nix/store/927h1lnimnga3gb2z8lj7ps19sjmgjx7-grafana-polystat-panel-2.1.4
/nix/store/85js187szmcmxa1lnpqhbiyn4hc83n4c-grafana-worldmap-panel-1.0.6
/nix/store/5qypnfwk6k5hpdpf5k08nxh9wi1d706r-redis-app-2.2.1
/nix/store/9qy4gc7jkc6rfyld21bd9iywlry0ajnl-redis-datasource-2.2.0
/nix/store/h6bafkxnyyx6jwyj5j0xis95f7l3k2hn-redis-explorer-app-2.1.1
```
