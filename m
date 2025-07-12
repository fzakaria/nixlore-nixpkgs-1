From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jumpy: 0.8.0 -> 0.12.2
Date: Sat, 12 Jul 2025 01:17:11 +0000
Message-ID: <377607.rc2202218601@nixpkgs.nixlore.dev>
In-Reply-To: <377607.rc2201541283@nixpkgs.nixlore.dev>
References: <377607@nixpkgs.nixlore.dev> <377607.rc2201541283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377607#discussion_r2202218601
X-GitHub-Login: phanirithvij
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

      mit # or
      asl20

I see `# or` used in many files for this purpose there's no reason to remove it here.
