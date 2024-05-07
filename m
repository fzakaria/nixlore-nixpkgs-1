From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] duckstation: 0.1-6292 -> 0.1-6658
Date: Tue, 07 May 2024 21:38:44 +0000
Message-ID: <309064.rc1593133590@nixpkgs.nixlore.dev>
In-Reply-To: <309064.rc1591018554@nixpkgs.nixlore.dev>
References: <309064@nixpkgs.nixlore.dev> <309064.rc1591018554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309064#discussion_r1593133590
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -41186,4 +41184,22 @@ with pkgs;
>    insulator2 = callPackage ../applications/misc/insulator2 {};
>  
>    animdl = python3Packages.callPackage ../applications/video/animdl { };
> +
> +  ### BY-NAME
> +
> +  duckstation = callPackage ../by-name/du/duckstation/package.nix {

> Also, we know well that all-packages.nix is too prone to merge conflicts sometimes, and this reduces conflicts a little bit.

Actually appending to the end of the file is super prone to merge conflicts and it was probably done one purpose to not create a new section. Please just leave the callPackage statement where it is.
