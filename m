From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luajitPackages.luatext, lua51Packages.luatext, lua52Packages.luatext, lua53Packages.luatext, lua54Packages.luatext: init at 2024-05-04
Date: Mon, 13 May 2024 07:59:44 +0000
Message-ID: <309030.rc1598037937@nixpkgs.nixlore.dev>
In-Reply-To: <309030.patch.88369ef55bd6@nixpkgs.nixlore.dev>
References: <309030@nixpkgs.nixlore.dev> <309030.patch.88369ef55bd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309030#discussion_r1598037937
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/luarocks-packages.csv b/maintainers/scripts/luarocks-packages.csv
> @@ -84,6 +84,7 @@ luasocket,,,,,,
>  luasql-sqlite3,,,,,,vyp
>  luassert,,,,,,
>  luasystem,,,,,,
> +luatext,https://github.com/f4z3r/luatext,,,,,

the package being on luarocks, you dont need `https://luarocks.org/modules/f4z3r/luatext` anymore. NB: The format has changed too and now this veryo column expects a full path towards the rockspec.
