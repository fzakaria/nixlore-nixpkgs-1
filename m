From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pymilter: 1.0.5 -> 1.0.6, replace bsddb3 with berkeleydb
Date: Fri, 21 Jun 2024 15:51:45 +0000
Message-ID: <321446.rc1649146342@nixpkgs.nixlore.dev>
In-Reply-To: <321446.patch.e46266428d86@nixpkgs.nixlore.dev>
References: <321446@nixpkgs.nixlore.dev> <321446.patch.e46266428d86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321446#discussion_r1649146342
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymilter/default.nix b/pkgs/development/python-modules/pymilter/default.nix
> @@ -14,29 +13,22 @@
> [...]
>      rev = "${pname}-${version}";
> -    hash = "sha256-gZUWEDVZfDRiOOdG3lpiQldHxm/93l8qYVOHOEpHhzQ=";
> +    hash = "sha256-plaWXwDAIsVzEtrabZuZj7T4WNfz2ntQHgcMCVf5S70=";
>    };
>  
>    buildInputs = [ libmilter ];
>    nativeCheckInputs = [ pyasyncore ];
>    propagatedBuildInputs = [

```suggestion
  dependencies = [
```
