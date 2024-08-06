From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] firefly-iii-data-importer: init at 1.5.4
Date: Tue, 06 Aug 2024 14:31:35 +0000
Message-ID: <331823.rc1705649642@nixpkgs.nixlore.dev>
In-Reply-To: <331823.rc1704392489@nixpkgs.nixlore.dev>
References: <331823@nixpkgs.nixlore.dev> <331823.rc1704392489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331823#discussion_r1705649642
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/firefly-iii-data-importer.nix b/nixos/modules/services/web-apps/firefly-iii-data-importer.nix
> @@ -0,0 +1,324 @@
> [...]
> +      default = {
> +        "pm" = "dynamic";
> +        "pm.max_children" = 32;
> +        "pm.start_servers" = 2;
> +        "pm.min_spare_servers" = 2;
> +        "pm.max_spare_servers" = 4;
> +        "pm.max_requests" = 500;
> +      };

I've made this change, do have a look whether the way I've made it looks all right.
