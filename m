From: "robsliwi" <robsliwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bash: 5.2.p37 -> 5.3p0
Date: Sun, 06 Jul 2025 19:02:27 +0000
Message-ID: <422619.rc2188519621@nixpkgs.nixlore.dev>
In-Reply-To: <422619.patch.27347f2adbdf@nixpkgs.nixlore.dev>
References: <422619@nixpkgs.nixlore.dev> <422619.patch.27347f2adbdf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422619#discussion_r2188519621
X-GitHub-Login: robsliwi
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

Nit: with the removal of `8.2` in a lot of places there is still a 8.2 in the name of:
https://github.com/NixOS/nixpkgs/blob/cd0c161fa3c34cc6c8f4da2146f9706e7ac3ea19/pkgs/development/libraries/readline/no-arch_only-8.2.patch

It was introduced in https://github.com/NixOS/nixpkgs/pull/207083. Sadly I got no darwin here to test if this is still needed.

And bear with me if I just found something that is completely fine as it is :innocent:
