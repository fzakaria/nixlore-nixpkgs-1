From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafanaPlugins.yesoreyeram-infinity-datasource: init at 2.8.0
Date: Wed, 08 May 2024 06:24:47 +0000
Message-ID: <309670.rc1593448917@nixpkgs.nixlore.dev>
In-Reply-To: <309670.patch.42b4b9932587@nixpkgs.nixlore.dev>
References: <309670@nixpkgs.nixlore.dev> <309670.patch.42b4b9932587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309670#discussion_r1593448917
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/grafana/plugins/yesoreyeram-infinity-datasource/default.nix b/pkgs/servers/monitoring/grafana/plugins/yesoreyeram-infinity-datasource/default.nix
> @@ -0,0 +1,18 @@
> [...]
> +    aarch64-linux = "sha256-r9ObUaN8lF6S5p+ZjhOQ0KcSNgrbzya3PbKr+MlCly0=";
> +    x86_64-darwin = "sha256-TpyKqIGBxYM6edavYKbqBd2Kdz3UkST7kP90e69XY2s=";
> +    aarch64-darwin = "sha256-2QK5nypMdJ8lONGsrKqqR0oNnmcHGTD7mTazFv7AxCM=";
> +  };
> +  meta = with lib; {
> +    description = "CSV, JSON, GraphQL, XML and HTML datasource for grafana.";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ newam ];

You can also add me as a maintainer.
I currently use https://git.sr.ht/~pamplemousse/nix-utils/tree/main/item/pkgs/servers/monitoring/grafana/plugins/yesoreyeram-infinity-datasource/default.nix, but would be happier if it was in `nixpkgs` :+1:
