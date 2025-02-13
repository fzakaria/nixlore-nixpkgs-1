From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.cramjam: 2.8.3 -> 2.9.1-unstable-2025-01-04
Date: Thu, 13 Feb 2025 17:12:35 +0000
Message-ID: <381445.rc1954908358@nixpkgs.nixlore.dev>
In-Reply-To: <381445.rc1954904845@nixpkgs.nixlore.dev>
References: <381445@nixpkgs.nixlore.dev> <381445.rc1954904845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381445#discussion_r1954908358
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cramjam/default.nix b/pkgs/development/python-modules/cramjam/default.nix
> @@ -13,53 +13,54 @@
> [...]
>  buildPythonPackage rec {
>    pname = "cramjam";
> -  version = "2.8.3";
> +  # 2.9.1 ships with experimental decoders that were having issues.
> +  # They were removed afterwards but the change has not been released yet:
> +  # https://github.com/milesgranger/cramjam/pull/197
> +  # TODO: update to the next stable release when available
> +  version = "2.9.1-unstable-2025-01-04";

AFAIK, this is the convention for unstable versions.
