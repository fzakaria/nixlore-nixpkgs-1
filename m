From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ctestCheckHook: init, {pdal,gifticlib,zynaddsubfx}: migrate to ctestCheckHook
Date: Wed, 05 Feb 2025 09:29:36 +0000
Message-ID: <379426.rc1942523699@nixpkgs.nixlore.dev>
In-Reply-To: <379426.rc1942435491@nixpkgs.nixlore.dev>
References: <379426@nixpkgs.nixlore.dev> <379426.rc1942435491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379426#discussion_r1942523699
X-GitHub-Login: xokdvium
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

Thanks! Done
