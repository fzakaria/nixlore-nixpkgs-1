From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pysolfc: 2.21.0 -> 3.0.0
Date: Sun, 14 Jul 2024 16:24:08 +0000
Message-ID: <326917.rc1677165178@nixpkgs.nixlore.dev>
In-Reply-To: <326917.patch.ddf60d2d9dd0@nixpkgs.nixlore.dev>
References: <326917@nixpkgs.nixlore.dev> <326917.patch.ddf60d2d9dd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326917#discussion_r1677165178
X-GitHub-Login: SuperSandro2000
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

Why not inline this? The sources are not generated and the file also contains extra things like pname
