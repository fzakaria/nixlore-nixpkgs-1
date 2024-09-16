From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: migrate packages to by-name
Date: Mon, 16 Sep 2024 16:22:07 +0000
Message-ID: <341412.rc1761461398@nixpkgs.nixlore.dev>
In-Reply-To: <341412.rc1761457924@nixpkgs.nixlore.dev>
References: <341412@nixpkgs.nixlore.dev> <341412.rc1761457924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341412#discussion_r1761461398
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5100,22 +5055,8 @@ with pkgs;
> [...]
>    # the new one.
> -  pgf1 = callPackage ../tools/typesetting/tex/pgf-tikz/pgf-1.x.nix { };
> -
> -  pgf2 = callPackage ../tools/typesetting/tex/pgf-tikz/pgf-2.x.nix { };
> -
> -  pgf3 = callPackage ../tools/typesetting/tex/pgf-tikz/pgf-3.x.nix { };
> -
>    pgf = pgf2;

`aliases.nix` is for deprecation aliases.

https://github.com/NixOS/nixpkgs/blob/d52633a24c681fb4737664d5173c25bf330b244f/pkgs/top-level/aliases.nix#L3-L18
