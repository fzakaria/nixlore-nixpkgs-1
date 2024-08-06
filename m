From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] firefly-iii-data-importer: init at 1.5.4
Date: Tue, 06 Aug 2024 14:31:03 +0000
Message-ID: <331823.rc1705648726@nixpkgs.nixlore.dev>
In-Reply-To: <331823.rc1704394070@nixpkgs.nixlore.dev>
References: <331823@nixpkgs.nixlore.dev> <331823.rc1704394070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331823#discussion_r1705648726
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/firefly-iii-data-importer.nix b/nixos/modules/services/web-apps/firefly-iii-data-importer.nix
> @@ -0,0 +1,324 @@
> [...]
> +    ;
> +  inherit (lib.attrsets)
> +    mapAttrsToList
> +    genAttrs
> +    filterAttrs
> +    mapAttrs'
> +    nameValuePair
> +    ;

Fixed.
