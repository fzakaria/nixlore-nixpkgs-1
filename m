From: "alejandrosame" <alejandrosame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: add instructions to load development utilities
Date: Mon, 19 May 2025 22:29:12 +0000
Message-ID: <405658.rc2096564942@nixpkgs.nixlore.dev>
In-Reply-To: <405658.rc2096549905@nixpkgs.nixlore.dev>
References: <405658@nixpkgs.nixlore.dev> <405658.rc2096549905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405658#discussion_r2096564942
X-GitHub-Login: alejandrosame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/README.md b/doc/README.md
> @@ -34,7 +34,27 @@ $ nix-build doc
> [...]
>  If the build succeeds, the manual will be in `./result/share/doc/nixpkgs/manual.html`.
>  
> -### devmode
> +### Development environment
> +
> +In order to reduce repetition, consider using tools from the provided development environment:
> +
> +Load it from the Nixpkgs documentation directory with:

Hm, it was intentional as I tend to place them when breaking the flow of prose to show code or instructions. But I see the approach in nix.dev for example to not use them in cases like this so I removed then from here and nixpkgs's doc README.
