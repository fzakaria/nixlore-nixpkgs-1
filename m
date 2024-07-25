From: "dimitrijer" <dimitrijer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.janestreet: 0.16 -> 0.17
Date: Thu, 25 Jul 2024 19:14:46 +0000
Message-ID: <329201.rc1692004614@nixpkgs.nixlore.dev>
In-Reply-To: <329201.rc1690014325@nixpkgs.nixlore.dev>
References: <329201@nixpkgs.nixlore.dev> <329201.rc1690014325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329201#discussion_r1692004614
X-GitHub-Login: dimitrijer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -751,7 +751,9 @@ let
>  
>      # Jane Street
>      janePackage =
> -      if lib.versionOlder "4.13.1" ocaml.version
> +      if lib.versionOlder "5.0" ocaml.version

Sorry, I just realized my point is moot. At the moment, Ocaml 5.1 is at `5.1.1` in `pkgs/development/compilers/ocaml/5.1.nix`, and it won't go lower than that moving forward. I'll make the change here and below.
