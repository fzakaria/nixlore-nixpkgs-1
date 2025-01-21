From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.picologging: fix build; python313Packages.psycopg: 3.2.3 -> 3.2.4 ; litestar: build for all python version
Date: Tue, 21 Jan 2025 10:22:59 +0000
Message-ID: <374977.rc1923457434@nixpkgs.nixlore.dev>
In-Reply-To: <374977.rc1923407071@nixpkgs.nixlore.dev>
References: <374977@nixpkgs.nixlore.dev> <374977.rc1923407071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374977#discussion_r1923457434
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/shapely/default.nix b/pkgs/development/python-modules/shapely/default.nix
> @@ -68,11 +68,11 @@ buildPythonPackage rec {
> [...]
> +  meta = {
>      changelog = "https://github.com/shapely/shapely/blob/${version}/CHANGES.txt";
>      description = "Manipulation and analysis of geometric objects";
>      homepage = "https://github.com/shapely/shapely";
> -    license = licenses.bsd3;
> -    maintainers = teams.geospatial.members;
> +    license = lib.licenses.bsd3;
> +    maintainers = lib.teams.geospatial.members;

https://github.com/NixOS/nixpkgs/pull/373573
