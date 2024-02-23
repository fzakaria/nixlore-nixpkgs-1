From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hexfiend: 2.16.0 -> 2.17.1
Date: Fri, 23 Feb 2024 21:46:54 +0000
Message-ID: <290243.rc1501205445@nixpkgs.nixlore.dev>
In-Reply-To: <290243.patch.db3868e64cd9@nixpkgs.nixlore.dev>
References: <290243@nixpkgs.nixlore.dev> <290243.patch.db3868e64cd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290243#discussion_r1501205445
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/hexfiend/default.nix b/pkgs/os-specific/darwin/hexfiend/default.nix
> @@ -1,12 +1,19 @@
> [...]
> -  version = "2.16.0";
> +  version = "2.17.1";
>  
>    src = fetchurl {
> -    url = "https://github.com/HexFiend/HexFiend/releases/download/v${version}/Hex_Fiend_${lib.versions.majorMinor version}.dmg";
> -    sha256 = "sha256-jO57bW5TyuQ0mjKKsSwDoGLp2TZ1d+m159flVGaVrLc=";
> +    url = "https://github.com/HexFiend/HexFiend/releases/download/v${version}/Hex_Fiend_${urlSuffix version}.dmg";
> +    sha256 = "sha256-QpGmpxDpdS+sJtsNtp0VSAd9WJXaZiKTH4yDsDK8FSk=";

```suggestion
    hash = "sha256-QpGmpxDpdS+sJtsNtp0VSAd9WJXaZiKTH4yDsDK8FSk=";
```
