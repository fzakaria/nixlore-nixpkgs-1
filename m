From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stalwart-mail: 0.6.0 -> 0.8.0; rocksdb_8_11: init at 8.11.4
Date: Wed, 15 May 2024 08:58:00 +0000
Message-ID: <304812.rc1601235814@nixpkgs.nixlore.dev>
In-Reply-To: <304812.rc1597723957@nixpkgs.nixlore.dev>
References: <304812@nixpkgs.nixlore.dev> <304812.rc1597723957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304812#discussion_r1601235814
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stalwart-mail/package.nix b/pkgs/by-name/st/stalwart-mail/package.nix
> @@ -25,13 +27,11 @@ rustPlatform.buildRustPackage {
> [...]
> +    hash = "sha256-Hpb7/GLrbZkruY3UTWdwIzwiwgcCT/JzFnUH5tCZaOQ=";
>      fetchSubmodules = true;
>    };
>  
> -  cargoLock = {
> -    lockFile = ./Cargo.lock;
> -  };
> +  cargoHash = "sha256-/q+27KM/syWmRUiXhrzRqG8arjD007jL5JedU4RGC20=";

This is a really good addition, but in case this is optional, I would like to have this into a separate PR because this is already quite complex
