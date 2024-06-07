From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julius: darwin build, add maintainer
Date: Fri, 07 Jun 2024 21:23:35 +0000
Message-ID: <318047.rc1631708200@nixpkgs.nixlore.dev>
In-Reply-To: <318047.rc1631688342@nixpkgs.nixlore.dev>
References: <318047@nixpkgs.nixlore.dev> <318047.rc1631688342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318047#discussion_r1631708200
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/julius/default.nix b/pkgs/games/julius/default.nix
> @@ -5,8 +5,15 @@
>  , SDL2_mixer
>  , cmake
>  , libpng
> +, runCommand
> +, darwin ? null

Good to know, thanks!
