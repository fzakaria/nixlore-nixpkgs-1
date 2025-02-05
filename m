From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ctestCheckHook: init, {pdal,gifticlib,zynaddsubfx}: migrate to ctestCheckHook
Date: Wed, 05 Feb 2025 08:29:07 +0000
Message-ID: <379426.rc1942435491@nixpkgs.nixlore.dev>
In-Reply-To: <379426.patch.091041ceddd1@nixpkgs.nixlore.dev>
References: <379426@nixpkgs.nixlore.dev> <379426.patch.091041ceddd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379426#discussion_r1942435491
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdal/package.nix b/pkgs/by-name/pd/pdal/package.nix
> @@ -1,30 +1,33 @@
> [...]
> +  proj,
> +  sqlite,
> +  tiledb,
> +  xercesc,
> +  zlib,
> +  zstd,
> +
> +  ctestCheckHook,

Would you please move this line under `callPackage` (on line 4) ? 

Other than that, I like the idea of this new ctest hook and I'm happy with using it for PDAL. Thank you !
