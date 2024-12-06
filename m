From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosModules.MooseFS: Improve
Date: Fri, 06 Dec 2024 19:15:44 +0000
Message-ID: <360140.rc1873867793@nixpkgs.nixlore.dev>
In-Reply-To: <360140.rc1873480712@nixpkgs.nixlore.dev>
References: <360140@nixpkgs.nixlore.dev> <360140.rc1873480712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360140#discussion_r1873867793
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/moosefs.nix b/nixos/modules/services/network-filesystems/moosefs.nix
> @@ -66,40 +46,37 @@ let
> [...]
>          default = true;
>          example = true;
> -        description = "Run daemons as user moosefs instead of root.";
> +        description = "Run daemons as moosefs user instead of root for better security.";
>        };
>  
> -      client.enable = lib.mkEnableOption "Moosefs client";
> +      client.enable = lib.mkEnableOption ("MooseFS client");

Have remove this.
