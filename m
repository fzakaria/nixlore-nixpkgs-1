From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wastebin: init at 2.4.3
Date: Wed, 14 Feb 2024 08:37:24 +0000
Message-ID: <287455.rc1489100382@nixpkgs.nixlore.dev>
In-Reply-To: <287455.rc1488864244@nixpkgs.nixlore.dev>
References: <287455@nixpkgs.nixlore.dev> <287455.rc1488864244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287455#discussion_r1489100382
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/wastebin.nix b/nixos/modules/services/misc/wastebin.nix
> @@ -0,0 +1,164 @@
> [...]
> +          };
> +
> +          WASTEBIN_CACHE_SIZE = mkOption {
> +            default = 128;
> +            type = types.int;
> +            description = lib.mdDoc ''
> +              Number of rendered syntax highlight items to cache. Can be disabled by setting to 0.
> +            '';

fixed.
