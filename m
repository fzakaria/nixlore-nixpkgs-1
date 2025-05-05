From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lux-cli: init at 0.3.14, luaPackages.lux-lua: init at 0.1.0
Date: Mon, 05 May 2025 16:01:53 +0000
Message-ID: <404226.rc2073726821@nixpkgs.nixlore.dev>
In-Reply-To: <404226.patch.45c8c4b193a6@nixpkgs.nixlore.dev>
References: <404226@nixpkgs.nixlore.dev> <404226.patch.45c8c4b193a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404226#discussion_r2073726821
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lux-cli/package.nix b/pkgs/by-name/lu/lux-cli/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +      lua54Packages.lux-lua
> +    ];
> +  };
> +in
> +rustPlatform.buildRustPackage rec {
> +  pname = "lux-cli";
> +
> +  version = "0.3.13";

Anything important in new release that we want to bump right away? https://github.com/nvim-neorocks/lux/compare/v0.3.13...v0.3.14
