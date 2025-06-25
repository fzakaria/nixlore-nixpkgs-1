From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fosrl-gerbil: minor refactoring
Date: Wed, 25 Jun 2025 08:13:18 +0000
Message-ID: <419532.rc2166088753@nixpkgs.nixlore.dev>
In-Reply-To: <419532.rc2165594292@nixpkgs.nixlore.dev>
References: <419532@nixpkgs.nixlore.dev> <419532.rc2165594292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419532#discussion_r2166088753
X-GitHub-Login: SigmaSquadron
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

For consistency with Newt and Pangolin, and to better adhere to the naming guidelines:
> * For the pname attribute:
>   * It should be identical to the upstream package name.
