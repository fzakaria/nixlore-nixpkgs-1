From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chasemapper: init at 1.5.3
Date: Sun, 27 Apr 2025 19:48:00 +0000
Message-ID: <400088.rc2062708483@nixpkgs.nixlore.dev>
In-Reply-To: <400088.rc2062701911@nixpkgs.nixlore.dev>
References: <400088@nixpkgs.nixlore.dev> <400088.rc2062701911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400088#discussion_r2062708483
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/chasemapper.nix b/nixos/modules/services/web-apps/chasemapper.nix
> @@ -0,0 +1,495 @@
> [...]
> +        profile_selection = {
> +          profile_count = lib.mkOption {
> +            default = 2;
> +            description = ''
> +              How many profiles have been defined
> +            '';
> +            type = lib.types.int;
> +          };

I think in this case what you've done with the settings option makes sense, based on the fact that it won't start without a config.
