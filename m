From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] luajit: adjust defaults LUA_(C)PATH
Date: Wed, 21 Feb 2024 22:50:52 +0000
Message-ID: <286822.rc1498408596@nixpkgs.nixlore.dev>
In-Reply-To: <286822.rc1491735245@nixpkgs.nixlore.dev>
References: <286822@nixpkgs.nixlore.dev> <286822.rc1491735245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286822#discussion_r1498408596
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

i'm quite knowledgeable about lua itself, but i'm not actually that in-touch with the ecosystem (for example, i haven't actually used luarocks for any of my projects)
