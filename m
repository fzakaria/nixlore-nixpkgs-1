From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.cron-descriptor: update, add pypaHooks, drop "setup.py test"
Date: Wed, 31 Jul 2024 09:57:31 +0000
Message-ID: <331241.rc1698244278@nixpkgs.nixlore.dev>
In-Reply-To: <331241.patch.8abc62ae0c06@nixpkgs.nixlore.dev>
References: <331241@nixpkgs.nixlore.dev> <331241.patch.8abc62ae0c06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331241#discussion_r1698244278
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cron-descriptor/default.nix b/pkgs/development/python-modules/cron-descriptor/default.nix
> @@ -1,32 +1,32 @@
> [...]
>      owner = "Salamek";
>      repo = "cron-descriptor";
>      rev = "refs/tags/${version}";
> -    hash = "sha256-r5TMatjNYaPhPxhJbBGGshQf6VxKyBV6Za1lQoblxYA=";
> +    hash = "sha256-Bvg2diheQihhiCVJjHqdFxbatb/gXS/aRogpzhIproE=";
>    };
>  
> +  pyproject = true;

We usually put this below `version`.
