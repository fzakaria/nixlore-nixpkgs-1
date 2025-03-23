From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: drop copumpkin from maintainers
Date: Sun, 23 Mar 2025 13:41:21 +0000
Message-ID: <392354.rc2009120279@nixpkgs.nixlore.dev>
In-Reply-To: <392354.patch.7ef7b9244402@nixpkgs.nixlore.dev>
References: <392354@nixpkgs.nixlore.dev> <392354.patch.7ef7b9244402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392354#discussion_r2009120279
X-GitHub-Login: emilazy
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

Let’s not remove the pointer to the issue here, this stuff is indeed a mess that should be refactored, although #324817 might be more relevant these days.
