From: "zeshi09" <zeshi09@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] python3Packages.posting: init at 2.5.4
Date: Sun, 16 Mar 2025 10:58:29 +0000
Message-ID: <381460.rc1997559229@nixpkgs.nixlore.dev>
In-Reply-To: <381460.rc1997548909@nixpkgs.nixlore.dev>
References: <381460@nixpkgs.nixlore.dev> <381460.rc1997548909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381460#discussion_r1997559229
X-GitHub-Login: zeshi09
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/posting/default.nix b/pkgs/development/python-modules/posting/default.nix
> @@ -0,0 +1,130 @@
> [...]
> +  pydantic-settings,
> +  python-dotenv,
> +  watchfiles,
> +  toml,
> +  typer,
> +}:
> +let
> +  openapi-pydantic = buildPythonPackage rec {

Easier to support this package for me, for now. I will do my best later
