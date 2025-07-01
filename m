From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] formats.kdl: init
Date: Tue, 01 Jul 2025 00:08:25 +0000
Message-ID: <412029.rc2176168209@nixpkgs.nixlore.dev>
In-Reply-To: <412029.r2973110072@nixpkgs.nixlore.dev>
References: <412029@nixpkgs.nixlore.dev> <412029.r2973110072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412029#discussion_r2176168209
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/js/json2kdl/package.nix b/pkgs/by-name/js/json2kdl/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-PK/DduEy0BfHt0asEUR41lvUl++w/UTqZ0HFSuO2OVI=";
> +
> +  meta = {
> +    description = "Program that converts JSON files to KDL";
> +    homepage = "https://github.com/AgathaSorceress/json2kdl";
> +    license = lib.licenses.unfree; # NVPLv7+

Please add [the nvpl](https://git.pixie.town/thufie/npl-builder/src/branch/main/nvpl.md) to lib.licenses, which makes it easier for other packages to use it and actually tracks it as its own license (for allowing certain unfree licenses, for example)
