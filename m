From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] m1n1: init at 1.4.21
Date: Sun, 20 Jul 2025 16:34:49 +0000
Message-ID: <420888.rc2217880719@nixpkgs.nixlore.dev>
In-Reply-To: <420888.rc2217871868@nixpkgs.nixlore.dev>
References: <420888@nixpkgs.nixlore.dev> <420888.rc2217871868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420888#discussion_r2217880719
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/m1/m1n1/package.nix b/pkgs/by-name/m1/m1n1/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +    changelog = "https://github.com/AsahiLinux/m1n1/releases/tag/${finalAttrs.src.tag}";
> +    license = with lib.licenses; [
> +      # m1n1 embeds several libraries, all of which cannot be
> +      # unvendored easily.
> +
> +      # m1n1, minlzma, musl-libc
> +      mit
> +      # libfdt: dual BSD2 and GPL-2-or-later

> I can probably also install the `3rdparty_licenses` subdirectory as well so that the license information is accurate.

This seems unnecessary. The source is always attached to the derivation anyway.
