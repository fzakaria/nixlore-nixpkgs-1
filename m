From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lua-language-server: move to by-name; clean derivation
Date: Mon, 11 Nov 2024 13:02:27 +0000
Message-ID: <355032.rc1836639689@nixpkgs.nixlore.dev>
In-Reply-To: <355032.rc1836638030@nixpkgs.nixlore.dev>
References: <355032@nixpkgs.nixlore.dev> <355032.rc1836638030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355032#discussion_r1836639689
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lua-language-server/package.nix b/pkgs/by-name/lu/lua-language-server/package.nix
> @@ -28,36 +34,49 @@ stdenv.mkDerivation (finalAttrs: {
>    ];
>  
>    buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
> -    CoreFoundation
> -    Foundation
> -    ditto
> +    # aligned_alloc

It was a comment from my understanding, right @khaneliman ?
