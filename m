From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maturin: 1.7.1 -> 1.7.4
Date: Thu, 26 Sep 2024 03:57:53 +0000
Message-ID: <344530.rc1776320964@nixpkgs.nixlore.dev>
In-Reply-To: <344530.patch.b0976a6035bf@nixpkgs.nixlore.dev>
References: <344530@nixpkgs.nixlore.dev> <344530.patch.b0976a6035bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344530#discussion_r1776320964
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maturin/package.nix b/pkgs/by-name/ma/maturin/package.nix
> @@ -13,16 +13,16 @@
> [...]
> +  version = "1.7.3";
>  
>    src = fetchFromGitHub {
>      owner = "PyO3";
>      repo = "maturin";
>      rev = "v${version}";
> -    hash = "sha256-kFhY2ixZZrSA/YxLCQDLPjLqNWQI3zl5V1MLTPqQH60=";
> +    hash = "sha256-mqykdOGrru1IXpROdwjWonteJbbVA/YinZDP+Px44X0=";

```suggestion
    hash = "sha256-Zephf4mB3RI5YIAOIjfqIfgVANefkH63OQoPPMe417E=";
```
