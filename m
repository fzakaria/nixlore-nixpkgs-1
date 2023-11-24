From: "v-kat" <v-kat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trunk-ng: 0.17.10 -> 0.17.11
Date: Fri, 24 Nov 2023 13:24:15 +0000
Message-ID: <267586.rc1404351728@nixpkgs.nixlore.dev>
In-Reply-To: <267586.patch.a5fe83675784@nixpkgs.nixlore.dev>
References: <267586@nixpkgs.nixlore.dev> <267586.patch.a5fe83675784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267586#discussion_r1404351728
X-GitHub-Login: v-kat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/trunk-ng/package.nix b/pkgs/by-name/tr/trunk-ng/package.nix
> @@ -20,7 +20,7 @@ rustPlatform.buildRustPackage rec {
>    # requires network
>    checkFlags = [ "--skip=tools::tests::download_and_install_binaries" ];
>  
> -  cargoHash = "sha256-37nCqRTgbsg2cXu4xwYC/qfodPIxx97Qns8FQe9NroQ=";
> +  cargoHash = "sha256-O3e8v0r76VeMYODah2RYTmwr9WNAX+HPhYVmDuP2gfg=";

I believe he wants you to change the cargo hash to what he's suggesting.
