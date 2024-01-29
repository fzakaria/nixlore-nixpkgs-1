From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.riot: 0.0.5 -> 0.0.7
Date: Mon, 29 Jan 2024 11:11:15 +0000
Message-ID: <284417.rc1469436693@nixpkgs.nixlore.dev>
In-Reply-To: <284417.rc1469114026@nixpkgs.nixlore.dev>
References: <284417@nixpkgs.nixlore.dev> <284417.rc1469114026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284417#discussion_r1469436693
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/riot/default.nix b/pkgs/development/ocaml-modules/riot/default.nix
> @@ -1,33 +1,42 @@
> [...]
> -    hash = "sha256-Abe4LMxlaxK3MVlg2d8X60aCuPGvaOn+4zFx/uH5z4g=";
> +    hash = "sha256-t+PMBh4rZXi82dUljv3nLzZX5o1iagBbQ9FfGnr/dp4=";
>    };
>  
>    propagatedBuildInputs = [
>      bigstringaf
> +    cstruct
>      iomux

Good catch! iomux is not needed anymore. Thanks!
