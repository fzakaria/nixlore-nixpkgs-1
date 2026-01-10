From: "delliottxyz" <delliottxyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/services.resolved: Move to systemd tooling
Date: Sat, 10 Jan 2026 15:23:04 +0000
Message-ID: <416720.rc2678754511@nixpkgs.nixlore.dev>
In-Reply-To: <416720.rc2667013511@nixpkgs.nixlore.dev>
References: <416720@nixpkgs.nixlore.dev> <416720.rc2667013511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416720#discussion_r2678754511
X-GitHub-Login: delliottxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/resolved.nix b/nixos/modules/system/boot/resolved.nix
> @@ -2,160 +2,83 @@
> [...]
> -
> -    services.resolved.extraConfig = mkOption {
> -      default = "";
> -      type = types.lines;
> -      description = ''
> -        Extra config to append to resolved.conf.
> -      '';
> +      extraConfig = mkOption {

I kinda like having `extraConfig` just in case, but the prevailing sentiment seems to be against it, so I will just remove it.
