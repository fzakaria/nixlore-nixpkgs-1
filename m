From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sea-orm-cli: 1.1.8 -> 1.1.11
Date: Sun, 11 May 2025 17:00:46 +0000
Message-ID: <406221.rc2083573811@nixpkgs.nixlore.dev>
In-Reply-To: <406221.patch.a374c7a0fe5d@nixpkgs.nixlore.dev>
References: <406221@nixpkgs.nixlore.dev> <406221.patch.a374c7a0fe5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406221#discussion_r2083573811
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/sea-orm-cli/package.nix b/pkgs/by-name/se/sea-orm-cli/package.nix
> @@ -7,22 +7,21 @@
> [...]
>  }:
> -rustPlatform.buildRustPackage rec {
> +rustPlatform.buildRustPackage (finalAttrs: {
>    pname = "sea-orm-cli";
> -  version = "1.1.8";
> +  version = "1.1.11";
>  
>    src = fetchCrate {

sea-orm-cli [lacks lockfile](https://github.com/SeaQL/sea-orm/blob/4b4af1605addc5f5edbb0bd75b03644490004373/.gitignore#L3), so `fetchCrate` is used here.
