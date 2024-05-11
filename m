From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freshrss-extensions: init
Date: Sat, 11 May 2024 07:50:49 +0000
Message-ID: <307459.rc1597391797@nixpkgs.nixlore.dev>
In-Reply-To: <307459.patch.bf3e0af6baff@nixpkgs.nixlore.dev>
References: <307459@nixpkgs.nixlore.dev> <307459.patch.bf3e0af6baff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307459#discussion_r1597391797
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25821,6 +25821,8 @@ with pkgs;
>    freeradius = callPackage ../servers/freeradius { };
>  
>    freshrss = callPackage ../servers/web-apps/freshrss { };
> +  freshrss-utils = callPackage ../servers/web-apps/freshrss/extensions/freshrss-utils.nix { };

I think this line can be excluded
