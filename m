From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] presenterm: enable image support
Date: Wed, 06 Dec 2023 14:34:14 +0000
Message-ID: <272441.rc1417424154@nixpkgs.nixlore.dev>
In-Reply-To: <272441.rc1417420272@nixpkgs.nixlore.dev>
References: <272441@nixpkgs.nixlore.dev> <272441.rc1417420272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272441#discussion_r1417424154
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/presenterm/package.nix b/pkgs/by-name/pr/presenterm/package.nix
> @@ -7,12 +11,18 @@ rustPlatform.buildRustPackage rec {
> [...]
>  
> +  buildInputs = [
> +    libsixel
> +  ];
> +
>    cargoHash = "sha256-tEgXqvSyScO/J/56ykCda3ERrTDQj5jCxlMEDof/fCA=";
>  
> +  cargoBuildFlags = ["--features" "sixel"];

Done !
