From: "Daholli" <Daholli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microsoft-edge: refresh package
Date: Mon, 30 Jun 2025 08:56:57 +0000
Message-ID: <421185.rc2174573905@nixpkgs.nixlore.dev>
In-Reply-To: <421185.rc2174570598@nixpkgs.nixlore.dev>
References: <421185@nixpkgs.nixlore.dev> <421185.rc2174570598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421185#discussion_r2174573905
X-GitHub-Login: Daholli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/microsoft-edge/package.nix b/pkgs/by-name/mi/microsoft-edge/package.nix
> @@ -1,300 +1,143 @@
> [...]
> +      url = "mirror://gnome/sources/libxml2/${lib.versions.majorMinor version}/libxml2-${version}.tar.xz";
> +      hash = "sha256-J3KUyzMRmrcbK8gfL0Rem8lDW4k60VuyzSsOhZoO6Eo=";
> +    };
> +  };
>  in
> -
> -stdenvNoCC.mkDerivation (finalAttrs: {
> +stdenv.mkDerivation rec {

I think he started more or less from a blank file and was not aware we already took over maintaining the package
