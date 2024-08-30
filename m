From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] treewide/nixos: remove `with lib;` part 2
Date: Fri, 30 Aug 2024 00:05:31 +0000
Message-ID: <335618.rc1737523568@nixpkgs.nixlore.dev>
In-Reply-To: <335618.r2270429807@nixpkgs.nixlore.dev>
References: <335618@nixpkgs.nixlore.dev> <335618.r2270429807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335618#discussion_r1737523568
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/journald.nix b/nixos/modules/system/boot/systemd/journald.nix
> @@ -1,49 +1,46 @@
> [...]
> +      type = lib.types.str;
>        description = ''
>          Configures the rate limiting interval that is applied to all
>          messages generated on the system. This rate limiting is applied
>          per-service, so that two services which log do not interfere with
>          each other's limit. The value may be specified in the following
> -        units: s, min, h, ms, us. To turn off any kind of rate limiting,
> +        units: s, min, h, ms, us. To turn off lib.any kind of rate limiting,

revert
