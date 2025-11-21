From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] php85: init at 8.5.1
Date: Fri, 21 Nov 2025 15:49:18 +0000
Message-ID: <422308.rc2550205825@nixpkgs.nixlore.dev>
In-Reply-To: <422308.rc2550142465@nixpkgs.nixlore.dev>
References: <422308@nixpkgs.nixlore.dev> <422308.rc2550142465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422308#discussion_r2550205825
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
> @@ -58,6 +58,43 @@ lib.makeScope pkgs.newScope (
> [...]
> +          (fetchpatch {
> +            url = "https://raw.githubusercontent.com/php/php-src/refs/heads/PHP-8.5.0/ext/lexbor/patches/0005-Shrink-size-of-static-binary-search-tree.patch";
> +            hash = "sha256-2Hhu6RGu5hBJjx+cfNsTiJQsuQy5KCcfvi3ed4Pzmv8=";
> +          })
> +          (fetchpatch {
> +            url = "https://raw.githubusercontent.com/php/php-src/refs/heads/PHP-8.5.0/ext/lexbor/patches/0006-Patch-out-unused-CSS-style-code.patch";
> +            hash = "sha256-aP6oAkw/CA+DdYlZRGhwJaKIuY6zt5IHFcxoz4x3xj8=";
> +          })

Related issue report: https://github.com/php/php-src/issues/20548

Perhaps @ndossche might answer here?
