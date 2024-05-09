From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafanaPlugins.yesoreyeram-infinity-datasource: init at 2.8.0
Date: Thu, 09 May 2024 13:58:58 +0000
Message-ID: <309670.rc1595492261@nixpkgs.nixlore.dev>
In-Reply-To: <309670.rc1593448917@nixpkgs.nixlore.dev>
References: <309670@nixpkgs.nixlore.dev> <309670.rc1593448917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309670#discussion_r1595492261
X-GitHub-Login: newAM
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

Done!
