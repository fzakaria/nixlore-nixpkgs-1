From: "ixmatus" <ixmatus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clickhouse: 23.11.1.2711 -> 24.3.2.23
Date: Fri, 05 Apr 2024 18:45:57 +0000
Message-ID: <301642.rc1554153610@nixpkgs.nixlore.dev>
In-Reply-To: <301642.patch.6e53c551cda6@nixpkgs.nixlore.dev>
References: <301642@nixpkgs.nixlore.dev> <301642.patch.6e53c551cda6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301642#discussion_r1554153610
X-GitHub-Login: ixmatus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/clickhouse/default.nix b/pkgs/servers/clickhouse/default.nix
> @@ -206,7 +212,7 @@ in mkDerivation rec {
>      homepage = "https://clickhouse.com";
>      description = "Column-oriented database management system";
>      license = licenses.asl20;
> -    maintainers = with maintainers; [ orivej ];
> +    maintainers = with maintainers; [ orivej mbalatsko ];

@mbalatsko IIRC you need to be in a list of maintainers elsewhere in nixpkgs to add yourself here. If you are I'm fine with this change but if not, you may get an evaluation error.
