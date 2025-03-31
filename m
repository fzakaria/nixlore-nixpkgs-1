From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] databricks-cli: 0.244.0 -> 0.245.0
Date: Mon, 31 Mar 2025 21:43:41 +0000
Message-ID: <394869.rc2021816951@nixpkgs.nixlore.dev>
In-Reply-To: <394869.rc2021815230@nixpkgs.nixlore.dev>
References: <394869@nixpkgs.nixlore.dev> <394869.rc2021815230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394869#discussion_r2021816951
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/databricks-cli/package.nix b/pkgs/by-name/da/databricks-cli/package.nix
> @@ -60,15 +72,28 @@ buildGoModule rec {
>      git remote add origin https://github.com/databricks/cli.git
>    '';
>  
> -  meta = with lib; {
> +  __darwinAllowLocalNetworking = true;

This is not for the version check but for some tests to pass.
