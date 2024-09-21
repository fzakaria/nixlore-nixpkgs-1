From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libspng: fix cross compile
Date: Sat, 21 Sep 2024 09:53:38 +0000
Message-ID: <343426.rc1769524363@nixpkgs.nixlore.dev>
In-Reply-To: <343426.patch.5ea164c8db0f@nixpkgs.nixlore.dev>
References: <343426@nixpkgs.nixlore.dev> <343426.patch.5ea164c8db0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343426#discussion_r1769524363
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libspng/default.nix b/pkgs/development/libraries/libspng/default.nix
> @@ -32,13 +32,15 @@ stdenv.mkDerivation rec {
> [...]
>    nativeCheckInputs = [
>      cmake
> -    libpng
>    ];
>  
>    buildInputs = [
>      zlib
> +    libpng

spng advertises itself as an alternative, so why would it be a dependency?
