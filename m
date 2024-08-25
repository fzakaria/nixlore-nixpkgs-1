From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antares: 0.7.24 -> 0.7.28
Date: Sun, 25 Aug 2024 20:38:35 +0000
Message-ID: <335924.rc1730426899@nixpkgs.nixlore.dev>
In-Reply-To: <335924.patch.5c764c21d8ee@nixpkgs.nixlore.dev>
References: <335924@nixpkgs.nixlore.dev> <335924.patch.5c764c21d8ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335924#discussion_r1730426899
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/antares/package.nix b/pkgs/by-name/an/antares/package.nix
> @@ -1,30 +1,37 @@
> [...]
> +  version = "0.7.28";
>  
>    src = fetchFromGitHub {
>      owner = "antares-sql";
>      repo = "antares";
>      rev = "v${version}";
> -    hash = "sha256-jMtUDqxWwfXl9x61ycohTaacNAhWawL3Z4+OPW5nbOI=";
> +    hash = "sha256-zEoEAW68g9694Q284Qt5TCF+zMqxzhYa6GQw+dGnzEg=";

```suggestion
    hash = "sha256-nEI1G0A1c+xjALbIcItzh4CFxAeQPOD8h+Bs0aYnEfU=";
```
