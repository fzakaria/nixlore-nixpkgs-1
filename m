From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jumpy: 0.8.0 -> 0.12.2
Date: Thu, 10 Jul 2025 15:19:38 +0000
Message-ID: <377607.rc2198043640@nixpkgs.nixlore.dev>
In-Reply-To: <377607.rc2063324152@nixpkgs.nixlore.dev>
References: <377607@nixpkgs.nixlore.dev> <377607.rc2063324152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377607#discussion_r2198043640
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ju/jumpy/package.nix b/pkgs/by-name/ju/jumpy/package.nix
> @@ -76,15 +76,12 @@ rustPlatform.buildRustPackage rec {
> [...]
>      description = "Tactical 2D shooter played by up to 4 players online or on a shared screen";
>      mainProgram = "jumpy";
> -    homepage = "https://fishfight.org/";
> -    changelog = "https://github.com/fishfolk/jumpy/releases/tag/v${version}";
> -    license = with licenses; [
> -      mit # or
> -      asl20
> -    ];

Also the assets are covered by `cc-by-nc-40` license.
