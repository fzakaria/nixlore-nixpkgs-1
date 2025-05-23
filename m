From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cairosvg: 2.7.1 -> 2.8.2
Date: Fri, 23 May 2025 21:01:45 +0000
Message-ID: <410268.rc2105418477@nixpkgs.nixlore.dev>
In-Reply-To: <410268.rc2105412293@nixpkgs.nixlore.dev>
References: <410268@nixpkgs.nixlore.dev> <410268.rc2105412293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410268#discussion_r2105418477
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cairosvg/default.nix b/pkgs/development/python-modules/cairosvg/default.nix
> @@ -59,7 +57,7 @@ buildPythonPackage rec {
>  
>    meta = {
>      homepage = "https://cairosvg.org";
> -    changelog = "https://github.com/Kozea/CairoSVG/releases/tag/${version}";
> +    changelog = "https://github.com/Kozea/CairoSVG/releases/tag/${src.tag}";

Agreed. `update.nix` changed it and I'll change it back.
