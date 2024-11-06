From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.webexteamssdk: 1.6.1 -> 2.0.1
Date: Wed, 06 Nov 2024 21:31:45 +0000
Message-ID: <335240.rc1831736822@nixpkgs.nixlore.dev>
In-Reply-To: <335240.patch.87301fa10ac9@nixpkgs.nixlore.dev>
References: <335240@nixpkgs.nixlore.dev> <335240.patch.87301fa10ac9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335240#discussion_r1831736822
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/webexteamssdk/default.nix b/pkgs/development/python-modules/webexteamssdk/default.nix
> @@ -2,41 +2,34 @@
> [...]
> -  setuptools,
> -  versioneer,
> +  poetry-core,
> +  poetry-dynamic-versioning,
>  }:
>  
>  buildPythonPackage rec {
>    pname = "webexteamssdk";

The package was renamed, as was visible from the changelog.
