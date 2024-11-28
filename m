From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] treewide/nixos: remove `with lib;` part 3
Date: Thu, 28 Nov 2024 18:11:11 +0000
Message-ID: <335623.rc1862569760@nixpkgs.nixlore.dev>
In-Reply-To: <335623.rc1861362759@nixpkgs.nixlore.dev>
References: <335623@nixpkgs.nixlore.dev> <335623.rc1861362759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335623#discussion_r1862569760
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/redlib.nix b/nixos/modules/services/misc/redlib.nix
> @@ -88,8 +87,7 @@ in
>      };
>    };
>  
> -  config = mkIf cfg.enable {
> -    systemd.packages = [ cfg.package ];

removed the commit touching that file. already resolved via e286b91ebca6f7de81cefb87492440582a565990
