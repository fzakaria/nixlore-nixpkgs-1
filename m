From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] treewide: change some generic free to specific license part 2
Date: Wed, 20 Mar 2024 19:50:07 +0000
Message-ID: <295997.rc1532760943@nixpkgs.nixlore.dev>
In-Reply-To: <295997.rc1527014955@nixpkgs.nixlore.dev>
References: <295997@nixpkgs.nixlore.dev> <295997.rc1527014955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295997#discussion_r1532760943
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/biology/bicpl/default.nix b/pkgs/development/libraries/science/biology/bicpl/default.nix
> @@ -25,6 +25,6 @@ stdenv.mkDerivation rec {
>      description = "Brain Imaging Centre programming library";
>      maintainers = with maintainers; [ bcdarwin ];
>      platforms = platforms.unix;
> -    license   = licenses.free;
> +    license   = licenses.hpndUc;

Yes they should be added
