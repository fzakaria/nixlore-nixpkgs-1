From: "Conni2461" <Conni2461@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_18: drop due to upstream EOL
Date: Wed, 23 Apr 2025 09:16:56 +0000
Message-ID: <399426.rc2055620803@nixpkgs.nixlore.dev>
In-Reply-To: <399426.r2786568989@nixpkgs.nixlore.dev>
References: <399426@nixpkgs.nixlore.dev> <399426.r2786568989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399426#discussion_r2055620803
X-GitHub-Login: Conni2461
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fx/fx-cast-bridge/package.nix b/pkgs/by-name/fx/fx-cast-bridge/package.nix
> @@ -74,7 +74,8 @@ buildNpmPackage rec {
>        "aarch64-darwin"
>        "x86_64-darwin"
>      ]; # aarch64-linux wasn't support in upstream according to README
> -    broken = stdenv.hostPlatform.isDarwin;
> +    # Depends on nodejs_18 that has been removed.
> +    broken = true;

no longer broken after https://github.com/NixOS/nixpkgs/pull/400932
