From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bun: add baseline release
Date: Tue, 28 May 2024 14:52:13 +0000
Message-ID: <313760.rc1617402946@nixpkgs.nixlore.dev>
In-Reply-To: <313760.rc1616209270@nixpkgs.nixlore.dev>
References: <313760@nixpkgs.nixlore.dev> <313760.rc1616209270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313760#discussion_r1617402946
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15203,7 +15203,14 @@ with pkgs;
> [...]
> +  inherit
> +    ({
> +      bun = callPackage ../development/web/bun { };
> +      bunBaseline = callPackage ../development/web/bun/baseline.nix { };
> +    })
> +    bun
> +    bunBaseline
> +    ;

Yeah if this change could be applied that'd be great thanks
