From: "RatCornu" <RatCornu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] suwayomi-server: refactor; suwayomi-webui: init at 20251230.01
Date: Mon, 05 May 2025 18:15:04 +0000
Message-ID: <404187.rc2073940469@nixpkgs.nixlore.dev>
In-Reply-To: <404187.patch.651995563844@nixpkgs.nixlore.dev>
References: <404187@nixpkgs.nixlore.dev> <404187.patch.651995563844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404187#discussion_r2073940469
X-GitHub-Login: RatCornu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/suwayomi-server/package.nix b/pkgs/by-name/su/suwayomi-server/package.nix
> @@ -1,39 +1,55 @@
> [...]
>  }:
>  
>  let
> -  jdk = jdk17_headless;
> +  jdk = jdk21_headless;
>  in
>  
>  stdenvNoCC.mkDerivation (finalAttrs: {

You may add `rec` here to remove the `finalAttrs` in the package. This is purely a style comment, you can ignore this comment if you want.
