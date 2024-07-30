From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.greatfet: add missing dependencies
Date: Tue, 30 Jul 2024 11:59:46 +0000
Message-ID: <331055.rc1696841030@nixpkgs.nixlore.dev>
In-Reply-To: <331055.rc1696751603@nixpkgs.nixlore.dev>
References: <331055@nixpkgs.nixlore.dev> <331055.rc1696751603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331055#discussion_r1696841030
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/greatfet/default.nix b/pkgs/development/python-modules/greatfet/default.nix
> @@ -1,34 +1,54 @@
> [...]
> +    tqdm
>    ];
>  
> +  # Tests seem to require devices (or simulators) which are
> +  # not available in the build sandbox.
>    doCheck = false;
>  
>    preBuild = ''

Ok, maybe I made a mistake somewhere, not sure.
But as I said, it shouldn't matter now
