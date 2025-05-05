From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lux-cli: init at 0.3.14, luaPackages.lux-lua: init at 0.1.0
Date: Mon, 05 May 2025 15:55:19 +0000
Message-ID: <404226.rc2073713058@nixpkgs.nixlore.dev>
In-Reply-To: <404226.rc2073694148@nixpkgs.nixlore.dev>
References: <404226@nixpkgs.nixlore.dev> <404226.rc2073694148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404226#discussion_r2073713058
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

Well, this is introducing the concept into `overrides.nix`, though. 

EDIT: I guess we have 1 instance with `readline` building a package inside it.
