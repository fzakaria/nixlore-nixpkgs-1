From: "jackwilsdon" <jackwilsdon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dufs: init module
Date: Wed, 28 May 2025 15:08:14 +0000
Message-ID: <400582.rc2112152600@nixpkgs.nixlore.dev>
In-Reply-To: <400582.rc2112067092@nixpkgs.nixlore.dev>
References: <400582@nixpkgs.nixlore.dev> <400582.rc2112067092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400582#discussion_r2112152600
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/dufs.nix b/nixos/modules/services/misc/dufs.nix
> @@ -0,0 +1,227 @@
> [...]
> +            default = [ ];
> +            example = lib.literalExpression ''
> +              [
> +                "user:pass@/dir1:rw,/dir2"
> +                "@/dir3"
> +              ]
> +            '';
> +          };

I've removed this option and added an `authFile` option instead.
