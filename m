From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jumpy: 0.8.0 -> 0.12.2
Date: Fri, 11 Jul 2025 18:51:38 +0000
Message-ID: <377607.rc2201541283@nixpkgs.nixlore.dev>
In-Reply-To: <377607.patch.d1daa51173cb@nixpkgs.nixlore.dev>
References: <377607@nixpkgs.nixlore.dev> <377607.patch.d1daa51173cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377607#discussion_r2201541283
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ju/jumpy/package.nix b/pkgs/by-name/ju/jumpy/package.nix
> @@ -77,12 +85,12 @@ rustPlatform.buildRustPackage rec {
> [...]
> -    homepage = "https://fishfight.org/";
> -    changelog = "https://github.com/fishfolk/jumpy/releases/tag/v${version}";
> +    homepage = "https://fishfolk.org/games/jumpy";
> +    changelog = "https://github.com/fishfolk/jumpy/releases/tag/v${finalAttrs.version}";
>      license = with lib.licenses; [
> -      mit # or
> +      mit
>        asl20

```suggestion
      asl20
      
      # Assets
      cc-by-nc-40
```
