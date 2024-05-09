From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafanaPlugins.yesoreyeram-infinity-datasource: init at 2.8.0
Date: Thu, 09 May 2024 13:58:49 +0000
Message-ID: <309670.rc1595492084@nixpkgs.nixlore.dev>
In-Reply-To: <309670.rc1593448276@nixpkgs.nixlore.dev>
References: <309670@nixpkgs.nixlore.dev> <309670.rc1593448276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309670#discussion_r1595492084
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/grafana/plugins/yesoreyeram-infinity-datasource/default.nix b/pkgs/servers/monitoring/grafana/plugins/yesoreyeram-infinity-datasource/default.nix
> @@ -0,0 +1,18 @@
> +{ grafanaPlugin, lib }:
> +
> +grafanaPlugin {
> +  pname = "yesoreyeram-infinity-datasource";
> +  version = "2.6.3";
> +  zipHash = {

I downloaded the zip files with `wget`, ran a `sha256sum` on it, then a `nix hash to-sri --type sha256` to get it into SRI format.
