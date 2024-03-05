From: "eliandoran" <eliandoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photocollage: init at 1.4.6
Date: Tue, 05 Mar 2024 17:57:10 +0000
Message-ID: <277980.rc1513265211@nixpkgs.nixlore.dev>
In-Reply-To: <277980.rc1512506521@nixpkgs.nixlore.dev>
References: <277980@nixpkgs.nixlore.dev> <277980.rc1512506521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277980#discussion_r1513265211
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/photocollage/package.nix b/pkgs/by-name/ph/photocollage/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +python3Packages.buildPythonApplication {
> +  pname = "photocollage";
> +  version = "1.4.6";
> +
> +  src = fetchFromGitHub {
> +    owner = "adrienverge";
> +    repo = "PhotoCollage";
> +    rev = "29453db0a2b8e30c1fdc6a062d405eb58d917029"; # upstream maintainer currently does not tag releases

@doronbehar , apparently they do... thanks for noticing! :)
