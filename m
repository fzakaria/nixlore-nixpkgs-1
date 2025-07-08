From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.dtschema: 2024.02 -> 2025.06.1, nix-update-script, add myself to maintainer
Date: Tue, 08 Jul 2025 13:12:42 +0000
Message-ID: <417747.rc2192493919@nixpkgs.nixlore.dev>
In-Reply-To: <417747.rc2192334625@nixpkgs.nixlore.dev>
References: <417747@nixpkgs.nixlore.dev> <417747.rc2192334625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417747#discussion_r2192493919
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dtschema/default.nix b/pkgs/development/python-modules/dtschema/default.nix
> @@ -52,7 +55,10 @@ buildPythonPackage rec {
> [...]
>      ];
> -    maintainers = with maintainers; [ sorki ];
> +    maintainers = with maintainers; [
> +      sorki
> +      dramforever
> +    ];
>  
>      broken = (

pkgs.dt-schema is pinned to 4.17 and that's how it works. python3Packages.dtschema is still broken by default, yes.
