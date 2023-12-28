From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/jellyfin: add directory options
Date: Thu, 28 Dec 2023 01:48:22 +0000
Message-ID: <277220.rc1437324021@nixpkgs.nixlore.dev>
In-Reply-To: <277220.patch.ccf92aad9b5e@nixpkgs.nixlore.dev>
References: <277220@nixpkgs.nixlore.dev> <277220.patch.ccf92aad9b5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277220#discussion_r1437324021
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/jellyfin.nix b/nixos/modules/services/misc/jellyfin.nix
> @@ -24,6 +24,38 @@ in
> [...]
> +        description = lib.mdDoc ''
> +          directory containing the server cache.
> +        '';
> +      };
> +
> +      logDir = mkOption {
> +        type = types.path;
> +        default = "${cfg.dataDir}/log";

And a `defaultText` for this option too.
