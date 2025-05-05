From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lux-cli: init at 0.3.14, luaPackages.lux-lua: init at 0.1.0
Date: Mon, 05 May 2025 16:28:47 +0000
Message-ID: <404226.rc2073771530@nixpkgs.nixlore.dev>
In-Reply-To: <404226.rc2073694148@nixpkgs.nixlore.dev>
References: <404226@nixpkgs.nixlore.dev> <404226.rc2073694148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404226#discussion_r2073771530
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
> @@ -711,6 +711,8 @@ in
>      };
>    });
>  
> +  lux-lua = final.callPackage ./lux-lua.nix { inherit lua; };

Personally, I would do this in a separate PR.
