From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefly-iii: 6.2.6 -> 6.2.9, firefly-iii-data-importer: 1.6.0 -> 1.6.1
Date: Mon, 24 Feb 2025 15:24:54 +0000
Message-ID: <383245.rc1967869170@nixpkgs.nixlore.dev>
In-Reply-To: <383245.patch.9b7d73a0a23f@nixpkgs.nixlore.dev>
References: <383245@nixpkgs.nixlore.dev> <383245.patch.9b7d73a0a23f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383245#discussion_r1967869170
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firefly-iii/package.nix b/pkgs/by-name/fi/firefly-iii/package.nix
> @@ -13,13 +13,13 @@
> [...]
> +  version = "6.2.9";
>  
>    src = fetchFromGitHub {
>      owner = "firefly-iii";
>      repo = "firefly-iii";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-JMBnlWQ1dtib3vjF9US9RAegINF+NLqgPhJIkYjZm9A=";
> +    hash = "sha256-AMJ5Adyrks7Yk8X4ypwz0OdOlCWx+I2jfJQsX7SPvzk=";

```suggestion
    hash = "sha256-CF/Q7kLpNJuFxCvFuHdrobApjgnr4Fh991kgZLK0I5w=";
```
