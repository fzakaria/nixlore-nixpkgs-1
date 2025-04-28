From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hyperhdr: unvendoring
Date: Mon, 28 Apr 2025 20:43:20 +0000
Message-ID: <399079.rc2064591183@nixpkgs.nixlore.dev>
In-Reply-To: <399079.patch.650017cd9824@nixpkgs.nixlore.dev>
References: <399079@nixpkgs.nixlore.dev> <399079.patch.650017cd9824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399079#discussion_r2064591183
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyperhdr/package.nix b/pkgs/by-name/hy/hyperhdr/package.nix
> @@ -38,11 +45,30 @@ stdenv.mkDerivation rec {
> [...]
>      (cmakeBool "USE_SYSTEM_FLATBUFFERS_LIBS" true)
>      (cmakeBool "USE_SYSTEM_MBEDTLS_LIBS" true)
> +    (cmakeBool "USE_SYSTEM_NANOPB_LIBS" true)
> +    (cmakeBool "USE_SYSTEM_LUNASVG_LIBS" true)
> +    (cmakeBool "USE_SYSTEM_STB_LIBS" true)
>    ];
>  
>    buildInputs = [

Keep lists sorted
