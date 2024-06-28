From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stevenblack-blocklist: rev bump and improvements of module + package
Date: Fri, 28 Jun 2024 07:12:28 +0000
Message-ID: <321649.rc1658262845@nixpkgs.nixlore.dev>
In-Reply-To: <321649.rc1658262057@nixpkgs.nixlore.dev>
References: <321649@nixpkgs.nixlore.dev> <321649.rc1658262057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321649#discussion_r1658262845
X-GitHub-Login: Guanran928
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

Oh god, the diff looks ugly...

Remove `elem` and `optionals`
