From: "sinavir" <sinavir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanidm: 1.1.0-rc.16 backports
Date: Mon, 11 Mar 2024 07:34:42 +0000
Message-ID: <294824.rc1519256783@nixpkgs.nixlore.dev>
In-Reply-To: <294824.rc1519010491@nixpkgs.nixlore.dev>
References: <294824@nixpkgs.nixlore.dev> <294824.rc1519010491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294824#discussion_r1519256783
X-GitHub-Login: sinavir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/kanidm/default.nix b/pkgs/servers/kanidm/default.nix
> @@ -24,12 +24,12 @@ rustPlatform.buildRustPackage rec {
> [...]
> -    hash = "sha256-UavMiHe91UrCZfmG6b+yhdduOY2eKMev9HSjtXq1Tlw=";
> +    rev = "d407844e6a7e38f2a44d5aba181ee23054bf25e0";
> +    hash = "sha256-YXKMKoqxmdfRJ6wnGEjq4rNph9TA/pW8IVJ4YgibfCo=";
>    };
>  
>    cargoLock = {
> -    lockFile = ./Cargo.lock;
> +    lockFile = "${src}/Cargo.lock";

You are right. Thanks you
