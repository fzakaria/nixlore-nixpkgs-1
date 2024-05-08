From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafanaPlugins.yesoreyeram-infinity-datasource: init at 2.8.0
Date: Wed, 08 May 2024 06:24:07 +0000
Message-ID: <309670.rc1593448276@nixpkgs.nixlore.dev>
In-Reply-To: <309670.patch.42b4b9932587@nixpkgs.nixlore.dev>
References: <309670@nixpkgs.nixlore.dev> <309670.patch.42b4b9932587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309670#discussion_r1593448276
X-GitHub-Login: Pamplemousse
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

I am curious: how did you get the `zipHash`es for the platforms that you aren't using?
