From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] luajit: adjust defaults LUA_(C)PATH
Date: Thu, 22 Feb 2024 00:19:50 +0000
Message-ID: <286822.rc1498466637@nixpkgs.nixlore.dev>
In-Reply-To: <286822.rc1491735245@nixpkgs.nixlore.dev>
References: <286822@nixpkgs.nixlore.dev> <286822.rc1491735245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286822#discussion_r1498466637
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/luajit/default.nix b/pkgs/development/interpreters/luajit/default.nix
> @@ -79,9 +81,9 @@ stdenv.mkDerivation rec {
>      {
>        echo -e '
>          #undef  LUA_PATH_DEFAULT
> -        #define LUA_PATH_DEFAULT "./share/lua/${luaversion}/?.lua;./?.lua;./?/init.lua"
> +        #define LUA_PATH_DEFAULT "./?.lua;./share/lua/${luaversion}/?.lua;./share/lua/${luaversion}/?/init.lua;"

> structured envs

i looked this up and got zero results, it seems a lot of new nix features are still underdocumented, could you elaborate?
