From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lean4: 4.18.0 -> 4.19.0
Date: Thu, 08 May 2025 08:31:36 +0000
Message-ID: <405161.rc2079176307@nixpkgs.nixlore.dev>
In-Reply-To: <405161.patch.0ee203fa7bd4@nixpkgs.nixlore.dev>
References: <405161@nixpkgs.nixlore.dev> <405161.patch.0ee203fa7bd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405161#discussion_r2079176307
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/lean4/package.nix b/pkgs/by-name/le/lean4/package.nix
> @@ -8,29 +8,46 @@
> [...]
>  }:
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "lean4";
> -  version = "4.18.0";
> +  version = "4.19.0";
> +
> +  mimalloc-src = fetchFromGitHub {

Is there a good reason to use a vendored version instead of using mimalloc from nixpkgs?
