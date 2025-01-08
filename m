From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfm: use upstream patch, use `finalAttrs` pattern and remove `with lib;`
Date: Wed, 08 Jan 2025 06:59:02 +0000
Message-ID: <371519.rc1906567529@nixpkgs.nixlore.dev>
In-Reply-To: <371519.patch.6192e1577fb9@nixpkgs.nixlore.dev>
References: <371519@nixpkgs.nixlore.dev> <371519.patch.6192e1577fb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371519#discussion_r1906567529
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libfm/package.nix b/pkgs/by-name/li/libfm/package.nix
> @@ -18,20 +19,21 @@ let
> [...]
>    src = fetchurl {
> -    url = "mirror://sourceforge/pcmanfm/libfm-${version}.tar.xz";
> +    url = "mirror://sourceforge/pcmanfm/libfm-${finalAttrs.version}.tar.xz";
>      sha256 = "sha256-pQQmMDBM+OXYz/nVZca9VG8ii0jJYBU+02ajTofK0eU=";
>    };
>  
>    patches = [
> -    ./0001-fm-load-all-actions.patch

Also please drop the files.
