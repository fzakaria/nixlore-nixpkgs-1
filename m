From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clickhouse: 23.11.1.2711 -> 24.3.2.23
Date: Fri, 05 Apr 2024 10:01:31 +0000
Message-ID: <301642.rc1553309344@nixpkgs.nixlore.dev>
In-Reply-To: <301642.patch.6e53c551cda6@nixpkgs.nixlore.dev>
References: <301642@nixpkgs.nixlore.dev> <301642.patch.6e53c551cda6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301642#discussion_r1553309344
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/clickhouse/default.nix b/pkgs/servers/clickhouse/default.nix
> @@ -96,24 +98,33 @@ in mkDerivation rec {
> [...]
> -  } else null;
> -  rustDeps = if rustSupport then rustPlatform.fetchCargoTarball {
> -    inherit src;
> -    name = "rust-deps";
> -    preBuild = "cd rust";
> -    hash = "sha256-fWDAGm19b7uZv8aBdBoieY5c6POd8IxFXbGdtONpZbw=";
> -  } else null;
> +  corrosionSrc =

Please keep the old formatting
