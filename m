From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: drop copumpkin from maintainers
Date: Sun, 23 Mar 2025 13:46:26 +0000
Message-ID: <392354.rc2009121388@nixpkgs.nixlore.dev>
In-Reply-To: <392354.rc2009120279@nixpkgs.nixlore.dev>
References: <392354@nixpkgs.nixlore.dev> <392354.rc2009120279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392354#discussion_r2009121388
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-disk-image.nix b/nixos/lib/make-disk-image.nix
> @@ -447,8 +447,7 @@ let
>      mkdir -p $root
>  
>      # Copy arbitrary other files into the image
> -    # Semi-shamelessly copied from make-etc.sh. I (@copumpkin) shall factor this stuff out as part of
> -    # https://github.com/NixOS/nixpkgs/issues/23052.
> +    # Semi-shamelessly copied from make-etc.sh.

I totally agree that it's a mess (and did some work to clean-up image recently-ish with system.build.image and nixos-rebuild build-image), but I don't see how a reference to a 8 year old stale-issue helps here tbh
