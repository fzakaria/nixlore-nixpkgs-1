From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bash: 5.2.p37 -> 5.3p0
Date: Sun, 06 Jul 2025 20:06:10 +0000
Message-ID: <422619.rc2188555919@nixpkgs.nixlore.dev>
In-Reply-To: <422619.rc2188519621@nixpkgs.nixlore.dev>
References: <422619@nixpkgs.nixlore.dev> <422619.rc2188519621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422619#discussion_r2188555919
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9344,11 +9344,9 @@ with pkgs;
>      }
>    );
>  
> -  readline = readline82;
> -
>    readline70 = callPackage ../development/libraries/readline/7.0.nix { };
>  
> -  readline82 = callPackage ../development/libraries/readline/8.2.nix { };

Given that patch was generated against `readline-6.3` I would expect it to be still needed. Note: it's not `only-8.2`, but `no-arch_only`.
