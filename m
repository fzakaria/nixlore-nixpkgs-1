From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pflotran: fix parmetis support
Date: Mon, 10 Mar 2025 16:34:34 +0000
Message-ID: <388707.rc1987650809@nixpkgs.nixlore.dev>
In-Reply-To: <388707.patch.40bc904f5e99@nixpkgs.nixlore.dev>
References: <388707@nixpkgs.nixlore.dev> <388707.patch.40bc904f5e99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388707#discussion_r1987650809
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pf/pflotran/package.nix b/pkgs/by-name/pf/pflotran/package.nix
> @@ -30,15 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    (petsc.overrideAttrs rec {
> -      version = "3.21.4";
> -      src = fetchzip {
> -        url = "https://web.cels.anl.gov/projects/petsc/download/release-snapshots/petsc-${version}.tar.gz";
> -        hash = "sha256-l7v+ASBL9FLbBmBGTRWDwBihjwLe3uLz+GwXtn8u7e0=";
> -      };
> -    })
> +    myPetsc

```suggestion
    petsc'
```
