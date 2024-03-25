From: "lucasnethaj" <lucasnethaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raylib: 4.5.0 -> 5.0
Date: Mon, 25 Mar 2024 08:13:25 +0000
Message-ID: <284378.rc1537186616@nixpkgs.nixlore.dev>
In-Reply-To: <284378.rc1537115146@nixpkgs.nixlore.dev>
References: <284378@nixpkgs.nixlore.dev> <284378.rc1537115146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284378#discussion_r1537186616
X-GitHub-Login: lucasnethaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/raylib/default.nix b/pkgs/development/libraries/raylib/default.nix
> @@ -56,20 +56,17 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    patches = [
> -    # Patch version in CMakeList to 4.5.0
> -    # Remove this when updating to a new revision
> +    # Patch version in CMakeList to 5.0.0
> +    # The library author doesn't use cmake
> +    # So when updating this package please check that the resulting library extension matches the version
> +    # and either remove or update this patch
> +    # ie. resulting library should match libraylib.so.${finalAttrs.version}

:+1:
