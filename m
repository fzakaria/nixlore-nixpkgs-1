From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pinocchio: 2.6.20 -> 2.6.21
Date: Wed, 29 Nov 2023 23:18:26 +0000
Message-ID: <270680.rc1409980718@nixpkgs.nixlore.dev>
In-Reply-To: <270680.rc1409970749@nixpkgs.nixlore.dev>
References: <270680@nixpkgs.nixlore.dev> <270680.rc1409970749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270680#discussion_r1409980718
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pinocchio/default.nix b/pkgs/development/libraries/pinocchio/default.nix
> @@ -13,14 +13,14 @@
> [...]
>      repo = finalAttrs.pname;
>      rev = "v${finalAttrs.version}";
>      fetchSubmodules = true;
> -    hash = "sha256-Pu/trCpqdue7sQKDbLhyxTfgj/+xRiVcG7Luz6ZQXtM=";
> +    hash = "sha256-IaWAXzdzhU/wov+9ChzUeCp9SFNFV2/vGToXC35dkb8=";
>    };
>  
>    # error: use of undeclared identifier '__sincos'

Yes, removing it fixes the package on x86_64-darwin. Since ofborg already passes on other Hydra platforms, I'll push a fix and merge this PR (if no one comes before me).
