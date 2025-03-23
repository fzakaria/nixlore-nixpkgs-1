From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: drop copumpkin from maintainers
Date: Sun, 23 Mar 2025 18:51:32 +0000
Message-ID: <392354.rc2009197572@nixpkgs.nixlore.dev>
In-Reply-To: <392354.rc2009120279@nixpkgs.nixlore.dev>
References: <392354@nixpkgs.nixlore.dev> <392354.rc2009120279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392354#discussion_r2009197572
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

You proposed it as a change below at 16:41 and pushed to the branch at a minute or two later... and you did not even bother to remove the "I (@copumkin)" part in it or replace the 8 year old stale issue by the contemporary alternative proposed by @emilazy above. While doing so, you also just pushed as an extra commit while you are normally very keen to have "one commit per logical change" by your very own definition of "logical change"

Behaviour like this actively deters people from contributing.
