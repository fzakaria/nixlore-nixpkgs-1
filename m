From: "Masrkai" <Masrkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] super-productivity: 9.0.5 -> 10.0.2
Date: Mon, 09 Sep 2024 17:35:07 +0000
Message-ID: <340675.rc1750652656@nixpkgs.nixlore.dev>
In-Reply-To: <340675.rc1750410048@nixpkgs.nixlore.dev>
References: <340675@nixpkgs.nixlore.dev> <340675.rc1750410048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340675#discussion_r1750652656
X-GitHub-Login: Masrkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/super-productivity/default.nix b/pkgs/applications/office/super-productivity/default.nix
> @@ -2,16 +2,17 @@
> [...]
> +    hash = "sha256-TPe2wijTzlro9rtESJHPL1phtraSW5kTHfctSTTumGs=";
>      name = "${pname}-${version}.AppImage";
>    };
>  
>    appimageContents = appimageTools.extractType2 {
> -    inherit pname version src;
> +    name = "${pname}-${version}";
> +    inherit src;

okay, thanks for the help it's the first time i ever contribute to nixpkgs
