From: "shokerplz" <shokerplz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cloudflare-ddns: init at 1.15.1
Date: Sun, 14 Sep 2025 23:27:18 +0000
Message-ID: <394668.rc2347642059@nixpkgs.nixlore.dev>
In-Reply-To: <394668.rc2342564941@nixpkgs.nixlore.dev>
References: <394668@nixpkgs.nixlore.dev> <394668.rc2342564941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394668#discussion_r2347642059
X-GitHub-Login: shokerplz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/cloudflare-ddns.nix b/nixos/modules/services/networking/cloudflare-ddns.nix
> @@ -0,0 +1,327 @@
> [...]
> +      description = ''
> +        Duration for which API responses (like Zone ID, Record IDs) are cached.
> +        Uses Go's duration format (e.g., "6h", "1h30m").
> +      '';
> +    };
> +
> +    ttl = lib.mkOption {
> +      type = lib.types.int;

done
