From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] aseprite: 1.3.6 -> 1.3.7
Date: Thu, 13 Jun 2024 15:26:33 +0000
Message-ID: <317258.rc1638413215@nixpkgs.nixlore.dev>
In-Reply-To: <317258.patch.63b0d8645b73@nixpkgs.nixlore.dev>
References: <317258@nixpkgs.nixlore.dev> <317258.patch.63b0d8645b73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317258#discussion_r1638413215
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/aseprite/package.nix b/pkgs/by-name/as/aseprite/package.nix
> @@ -106,7 +124,7 @@ stdenv.mkDerivation rec {
>          This version is not redistributable: https://dev.aseprite.org/2016/09/01/new-source-code-license/
>          Consider supporting the developer: https://aseprite.org/#buy
>        '';
> -    maintainers = with maintainers; [ orivej ];
> -    platforms = platforms.linux;
> +    maintainers = with lib.maintainers; [ orivej vigress8 ];

It is ideal to make a different commit for adding yourself as maintainer, the reason for that is that it can be reversed directly whenever you decide to no longer be a maintainer. And it won't affect the package.

Commit message:
> aseprite: add vigress8 as maintainer
