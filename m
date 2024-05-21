From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qqmusic: init at 1.1.5
Date: Tue, 21 May 2024 08:18:37 +0000
Message-ID: <312961.rc1607861859@nixpkgs.nixlore.dev>
In-Reply-To: <312961.patch.e7ce805987b8@nixpkgs.nixlore.dev>
References: <312961@nixpkgs.nixlore.dev> <312961.patch.e7ce805987b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312961#discussion_r1607861859
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qq/qqmusic/package.nix b/pkgs/by-name/qq/qqmusic/package.nix
> @@ -0,0 +1,140 @@
> [...]
> +  ...
> +}:
> +################################################################################
> +# Mostly based on qqmusic-bin package from AUR:
> +# https://aur.archlinux.org/packages/qqmusic-bin
> +################################################################################
> +let
> +  libraries = [

Maybe just move this to `buildInputs` and refer to it as `finalAttrs.buildInputs` during the install phase?
