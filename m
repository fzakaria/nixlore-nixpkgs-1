From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zig_0_13: init
Date: Fri, 07 Jun 2024 19:36:33 +0000
Message-ID: <317861.rc1631617515@nixpkgs.nixlore.dev>
In-Reply-To: <317861.patch.55fcb63b2c3c@nixpkgs.nixlore.dev>
References: <317861@nixpkgs.nixlore.dev> <317861.patch.55fcb63b2c3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317861#discussion_r1631617515
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/0.13/hook.nix b/pkgs/development/compilers/zig/0.13/hook.nix
> @@ -0,0 +1,47 @@
> [...]
> +    # be controlled by the upstream development team - being up to that team
> +    # exposing or not that flags to the outside (especially the package manager
> +    # teams).
> +
> +    # Because of this hurdle, @andrewrk from Zig Software Foundation proposed
> +    # some solutions for this issue. Hopefully they will be implemented in
> +    # future releases of Zig. When this happens, this flagset should be
> +    # revisited accordingly.

This has happened, they were implemented
