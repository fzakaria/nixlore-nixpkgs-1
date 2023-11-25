From: "pongo1231" <pongo1231@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] extest: init at 1.0.2
Date: Sat, 25 Nov 2023 13:55:18 +0000
Message-ID: <269881.rc1405003903@nixpkgs.nixlore.dev>
In-Reply-To: <269881@nixpkgs.nixlore.dev>
References: <269881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269881#discussion_r1405003903
X-GitHub-Login: pongo1231
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -37755,6 +37755,8 @@ with pkgs;
>  
>    endless-sky = callPackage ../games/endless-sky { };
>  
> +  extest = callPackage ../games/extest { };

AFAIK new packages should prefer pkgs/by-name/ instead to avoid merge conflicts.
