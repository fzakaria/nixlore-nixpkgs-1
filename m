From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lux-cli: init at 0.3.14, luaPackages.lux-lua: init at 0.1.0
Date: Mon, 05 May 2025 06:32:28 +0000
Message-ID: <404226.rc2072903396@nixpkgs.nixlore.dev>
In-Reply-To: <404226.rc2072732961@nixpkgs.nixlore.dev>
References: <404226@nixpkgs.nixlore.dev> <404226.rc2072732961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404226#discussion_r2072903396
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lux-cli/package.nix b/pkgs/by-name/lu/lux-cli/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +    paths = [
> +      lua51Packages.lux-lua
> +      lua52Packages.lux-lua
> +      lua53Packages.lux-lua
> +      lua54Packages.lux-lua
> +    ];
> +  };
> +in

Yep. This is a temporary solution, until https://github.com/nvim-neorocks/lux/issues/655 has been implemented.
I left a comment about that in the `postFixup` phase.
