From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stevenblack-blocklist: rev bump and improvements of module + package
Date: Fri, 28 Jun 2024 07:22:58 +0000
Message-ID: <321649.rc1658274064@nixpkgs.nixlore.dev>
In-Reply-To: <321649.rc1658262057@nixpkgs.nixlore.dev>
References: <321649@nixpkgs.nixlore.dev> <321649.rc1658262057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321649#discussion_r1658274064
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/stevenblack.nix b/nixos/modules/config/stevenblack.nix
> @@ -1,34 +1,51 @@
> [...]
> +    maintainers
> +    mkEnableOption
> +    mkIf
> +    mkPackageOption
> +    mkOption
> +    optionals
> +    types
> +    ;

It does look kinda ugly 😭 but this is how nixfmt wanted it. Will sort via nvim sort tho
