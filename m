From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hieroglyphic: 1.1.0 -> 2.1.0
Date: Mon, 25 Nov 2024 00:01:28 +0000
Message-ID: <357401.rc1855629000@nixpkgs.nixlore.dev>
In-Reply-To: <357401.rc1852116097@nixpkgs.nixlore.dev>
References: <357401@nixpkgs.nixlore.dev> <357401.rc1852116097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357401#discussion_r1855629000
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hi/hieroglyphic/package.nix b/pkgs/by-name/hi/hieroglyphic/package.nix
> @@ -19,18 +19,18 @@
> [...]
> +  version = "2.0.0";
>  
>    src = fetchFromGitHub {
>      owner = "FineFindus";
>      repo = "Hieroglyphic";
>      rev = "refs/tags/v${finalAttrs.version}";
> -    hash = "sha256-8UUFatJwtxqumhHd0aiPk6nKsaaF/jIIqMFxXye0X8U=";
> +    hash = "sha256-bRxG+NHwHPJ2J/zTFks6M/Uy7XQ0cm8FBzlBC4yORm4=";

these files in `data/resources/icons` differ only by case:
```
c3RtYXJ5cmQtT1QxLV9sYmFn-symbolic.svg
c3RtYXJ5cmQtT1QxLV9SYmFn-symbolic.svg
```

`LV9s` -> `LV9S`
