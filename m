From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] build-support/php: refactor build scripts
Date: Mon, 03 Mar 2025 20:55:27 +0000
Message-ID: <386757.rc1978181771@nixpkgs.nixlore.dev>
In-Reply-To: <386757.rc1978155063@nixpkgs.nixlore.dev>
References: <386757@nixpkgs.nixlore.dev> <386757.rc1978155063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386757#discussion_r1978181771
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/php/builders/v2/build-composer-vendor.nix b/pkgs/build-support/php/builders/v2/build-composer-vendor.nix
> @@ -8,14 +8,14 @@ let
> [...]
> +      php ? finalAttrs.php or toplevel.php,
> +      composer ? finalAttrs.php.packages.composer or toplevel.php.packages.composer,
> +      composerLock ? finalAttrs.composerLock or null,
> +      vendorHash ? finalAttrs.vendorHash or "",
> +      composerNoDev ? finalAttrs.composerNoDev or true,
> +      composerNoPlugins ? finalAttrs.composerNoPlugins or true,
> +      composerNoScripts ? finalAttrs.composerNoScripts or true,
> +      composerStrictValidation ? finalAttrs.composerStrictValidation or true,

You're right, I fixed it.
