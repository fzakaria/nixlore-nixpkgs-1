From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpPackages.castor: 0.11.1 -> 0.13.1
Date: Mon, 04 Mar 2024 20:42:44 +0000
Message-ID: <293272.rc1511766718@nixpkgs.nixlore.dev>
In-Reply-To: <293272.rc1511323585@nixpkgs.nixlore.dev>
References: <293272@nixpkgs.nixlore.dev> <293272.rc1511323585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293272#discussion_r1511766718
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/castor/default.nix b/pkgs/development/php-packages/castor/default.nix
> @@ -8,22 +8,21 @@
> [...]
> -  vendorHash = "sha256-+ORwa3+tkVJ9KU+9URg+1lyHoL1swxg6DG5ex8HjigE=";
> +  vendorHash = "sha256-KbmovAnejShyVclF4IcZ9ckUOWysfEz3DFqE8OxlzI0=";
>  
>    nativeBuildInputs = [ installShellFiles ];
>  
>    # install shell completions
>    postInstall = ''
> -    echo "yes" | ${php}/bin/php $out/share/php/castor/bin/castor

@patka-123 ^^
