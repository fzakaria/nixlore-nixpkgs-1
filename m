From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fosrl-gerbil: minor refactoring
Date: Wed, 25 Jun 2025 03:43:27 +0000
Message-ID: <419532.rc2165594292@nixpkgs.nixlore.dev>
In-Reply-To: <419532.patch.c463263dcfb7@nixpkgs.nixlore.dev>
References: <419532@nixpkgs.nixlore.dev> <419532.patch.c463263dcfb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419532#discussion_r2165594292
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/fosrl-gerbil/package.nix b/pkgs/by-name/fo/fosrl-gerbil/package.nix
> @@ -3,11 +3,10 @@
> [...]
>    fetchFromGitHub,
>    buildGoModule,
> -  replaceVars,
>  }:
>  
>  buildGoModule rec {
> -  pname = "fosrl-gerbil";
> +  pname = "gerbil";

Why is this change?
