From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] luajit: adjust defaults LUA_(C)PATH
Date: Wed, 06 Mar 2024 22:54:51 +0000
Message-ID: <286822.rc1515258632@nixpkgs.nixlore.dev>
In-Reply-To: <286822.patch.545c14d5e4d6@nixpkgs.nixlore.dev>
References: <286822@nixpkgs.nixlore.dev> <286822.patch.545c14d5e4d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286822#discussion_r1515258632
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/lua.section.md b/doc/languages-frameworks/lua.section.md
> @@ -17,6 +17,9 @@ The main package set contains aliases to these package sets, e.g.
>  `luaPackages` refers to `lua5_1.pkgs` and `lua52Packages` to
>  `lua5_2.pkgs`.
>  
> +Note that nixpkgs patches the non-luajit interpreters to avoid referring to
> +`/usr` and have `;;` (the "reset" LUA_PATH pattern) work correctly.

"reset" is a very odd way of saying "placeholder that will be replaced with the default value".
