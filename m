From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lux-cli: init at 0.3.14, luaPackages.lux-lua: init at 0.1.0
Date: Mon, 05 May 2025 15:43:50 +0000
Message-ID: <404226.rc2073694148@nixpkgs.nixlore.dev>
In-Reply-To: <404226.patch.d596e607f805@nixpkgs.nixlore.dev>
References: <404226@nixpkgs.nixlore.dev> <404226.patch.d596e607f805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404226#discussion_r2073694148
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
> @@ -711,6 +711,8 @@ in
>      };
>    });
>  
> +  lux-lua = final.callPackage ./lux-lua.nix { inherit lua; };

Ignore last comment, I see in the `installPhase` you're installing it as a lua directory. 

Should we get started on an approach for not crowding `overrides.nix` for package definitions, like we did with `vimPlugins`.
