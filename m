From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pysolfc: 2.21.0 -> 3.0.0
Date: Mon, 15 Jul 2024 23:30:32 +0000
Message-ID: <326917.rc1678502314@nixpkgs.nixlore.dev>
In-Reply-To: <326917.rc1677165178@nixpkgs.nixlore.dev>
References: <326917@nixpkgs.nixlore.dev> <326917.rc1677165178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326917#discussion_r1678502314
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pysolfc/package.nix b/pkgs/by-name/py/pysolfc/package.nix
> @@ -0,0 +1,108 @@
> [...]
> +  # Configurable options
> +  withFreecellSolver ? true,
> +  withPillow ? true,
> +  withPygame ? true,
> +}:
> +
> +let
> +  _sources = callPackage ./sources.nix { };

> The sources are not generated 

Yet.

>  and the file also contains extra things like pname

And a truckload of fetchers that clutter the package file.

It will be easier to generate such sources file if it is a single file.
