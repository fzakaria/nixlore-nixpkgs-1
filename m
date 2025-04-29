From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanidm: add darwin support
Date: Tue, 29 Apr 2025 17:24:16 +0000
Message-ID: <402861.rc2067015194@nixpkgs.nixlore.dev>
In-Reply-To: <402861.patch.054554bad7ec@nixpkgs.nixlore.dev>
References: <402861@nixpkgs.nixlore.dev> <402861.patch.054554bad7ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402861#discussion_r2067015194
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kanidm/generic.nix b/pkgs/by-name/ka/kanidm/generic.nix
> @@ -166,7 +166,7 @@ rustPlatform.buildRustPackage rec {
>        description = "Simple, secure and fast identity management platform";
>        homepage = "https://github.com/kanidm/kanidm";
>        license = licenses.mpl20;
> -      platforms = platforms.linux;
> +      platforms = platforms.linux ++ platforms.darwin;;

```suggestion
      platforms = platforms.linux ++ platforms.darwin;
```
