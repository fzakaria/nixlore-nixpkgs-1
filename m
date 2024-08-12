From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] casadi: build on darwin
Date: Mon, 12 Aug 2024 11:27:01 +0000
Message-ID: <333314.rc1713588550@nixpkgs.nixlore.dev>
In-Reply-To: <333314.patch.0f74c478965d@nixpkgs.nixlore.dev>
References: <333314@nixpkgs.nixlore.dev> <333314.patch.0f74c478965d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333314#discussion_r1713588550
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hp/hpipm/package.nix b/pkgs/by-name/hp/hpipm/package.nix
> @@ -26,7 +26,8 @@ stdenv.mkDerivation (finalAttrs: {
>    ];
>  
>    cmakeFlags = [
> -    "-DBLASFEO_PATH=${blasfeo}"
> +    "-DHPIPM_FIND_BLASFEO=ON"

Is this flag equivalent to the previous `"-DBLASFEO_PATH=${blasfeo}"` flag? Even if so, it would be nice if this change could be in a separate commit, or explained in the commit message.
