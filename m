From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freshrss-extensions: init
Date: Sun, 12 May 2024 18:12:48 +0000
Message-ID: <307459.rc1597686213@nixpkgs.nixlore.dev>
In-Reply-To: <307459.rc1597391797@nixpkgs.nixlore.dev>
References: <307459@nixpkgs.nixlore.dev> <307459.rc1597391797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307459#discussion_r1597686213
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25821,6 +25821,8 @@ with pkgs;
>    freeradius = callPackage ../servers/freeradius { };
>  
>    freshrss = callPackage ../servers/web-apps/freshrss { };
> +  freshrss-utils = callPackage ../servers/web-apps/freshrss/extensions/freshrss-utils.nix { };

Ok my idea here: make the `freshrss-utils` available, so users could provide extensions themself: https://github.com/NixOS/nixpkgs/blob/d33c545c3570fa544887fe1ae3d85bfd75ff6e00/nixos/modules/services/web-apps/freshrss.nix#L34
