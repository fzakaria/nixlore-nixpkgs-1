From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] treewide: change some generic free to specific license part 2
Date: Sat, 16 Mar 2024 01:38:02 +0000
Message-ID: <295997.rc1527014955@nixpkgs.nixlore.dev>
In-Reply-To: <295997.patch.4de5cc5aab11@nixpkgs.nixlore.dev>
References: <295997@nixpkgs.nixlore.dev> <295997.patch.4de5cc5aab11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295997#discussion_r1527014955
X-GitHub-Login: ghost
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

vendored `Images/ppm/COPYING` contains gpl3plus. does that matter?
