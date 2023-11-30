From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sgfutils: init at 0.25-unstable-2017-11-27
Date: Thu, 30 Nov 2023 12:15:47 +0000
Message-ID: <271166.rc1410588160@nixpkgs.nixlore.dev>
In-Reply-To: <271166@nixpkgs.nixlore.dev>
References: <271166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271166#discussion_r1410588160
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -38335,6 +38335,8 @@ with pkgs;
>  
>    sfrotz = callPackage ../games/sfrotz { };
>  
> +  sgfutils = callPackage ../games/sgfutils { };

Move this package into `pkgs/by-name/sg/sgfutils/package.nix` instead and drop the change to this file.

https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md
