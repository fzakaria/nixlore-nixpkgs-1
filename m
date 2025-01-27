From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.nixpkgs-updaters-library: init at 1.0.2
Date: Mon, 27 Jan 2025 10:41:32 +0000
Message-ID: <376386.rc1930317347@nixpkgs.nixlore.dev>
In-Reply-To: <376386.rc1930292121@nixpkgs.nixlore.dev>
References: <376386@nixpkgs.nixlore.dev> <376386.rc1930292121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376386#discussion_r1930317347
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -9454,6 +9456,8 @@ self: super: with self; {
>  
>    nunavut = callPackage ../development/python-modules/nunavut { };
>  
> +  nupd = callPackage ../development/python-modules/nupd { };

The project name is like that https://github.com/PerchunPak/nixpkgs-updaters-library/blob/main/pyproject.toml#L2 and we use that everywhere, for the attr, the pname and the directory. If we would allow custom nuances in the naming, it would be impossible to find anything. Also since nupd is not taken on pypi.org, there could easily come up a package in the future that clashes with this name.
