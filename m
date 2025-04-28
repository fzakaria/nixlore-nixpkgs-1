From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nwjs-sdk: 0.90.0 -> 0.100.1
Date: Mon, 28 Apr 2025 16:50:11 +0000
Message-ID: <348247.rc2064088029@nixpkgs.nixlore.dev>
In-Reply-To: <348247.patch.9f7eafbc956b@nixpkgs.nixlore.dev>
References: <348247@nixpkgs.nixlore.dev> <348247.patch.9f7eafbc956b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348247#discussion_r2064088029
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/nwjs/default.nix b/pkgs/development/tools/nwjs/default.nix
> @@ -99,7 +99,7 @@ stdenv.mkDerivation {
>        url = "https://dl.nwjs.io/v${version}/nwjs-${flavor}v${version}-linux-${bits}.tar.gz";
>        hash = {
>          "sdk-ia32" = "sha256-dETXtOdJ9/1wZ47l/j/K5moN4m+KNc7vu7wVGql8NXQ=";
> -        "sdk-x64" = "sha256-mRIKIrFIdXQ+tLled3ygJvMCBDKP08bl3IlqTbQmYq0=";
> +        "sdk-x64" = "sha256-d9/7mHxPzHk5vd4qDdzrWP8s6zUpg11/sjl/MIzVO/g=";
>          "ia32" = "sha256-+nGIQuWdPfctPNzDu7mkEUOmLx1cwcJoVCAk6ImNBxQ=";
>          "x64" = "sha256-uEb0GTONaR58nhjGAan1HCOqQKtQ2JDrTaSL+SfRY6E=";

hashes missing
