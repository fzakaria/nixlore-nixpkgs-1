From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] luaPackages.lze: init at 1.8.4
Date: Wed, 21 Aug 2024 07:12:01 +0000
Message-ID: <336067.rc1724525595@nixpkgs.nixlore.dev>
In-Reply-To: <336067.rc1724478072@nixpkgs.nixlore.dev>
References: <336067@nixpkgs.nixlore.dev> <336067.rc1724478072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336067#discussion_r1724525595
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
> @@ -2489,6 +2489,29 @@ buildLuarocksPackage {
> [...]
>  
> +lze = callPackage({ buildLuarocksPackage, fetchurl, fetchzip, luaOlder }:
> +buildLuarocksPackage {
> +  pname = "lze";
> +  version = "1.5.0-1";
> +  knownRockspec = (fetchurl {
> +    url    = "mirror://luarocks/lze-1.5.0-1.rockspec";
> +    sha256 = "1ag7kczm71s6wfjhsahcmxxj8xizxb2xlk6fcw5lvgqvibvcv5w1";

Thats what I put in the original commit because the generator kept failing on random things when ran on the whole csv (my poor computer haha I didnt know what I was asking of it when I ran the command)

I also tried deleting all but my entry from the csv and running it just to be sure and the output is the same with either command.
