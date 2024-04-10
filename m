From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] luaPackages: update on 2024-04-12
Date: Wed, 10 Apr 2024 06:20:35 +0000
Message-ID: <294057.rc1558907044@nixpkgs.nixlore.dev>
In-Reply-To: <294057.patch.063fa3f37d10@nixpkgs.nixlore.dev>
References: <294057@nixpkgs.nixlore.dev> <294057.patch.063fa3f37d10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294057#discussion_r1558907044
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
> @@ -353,17 +353,17 @@ buildLuarocksPackage {
> [...]
>    }).outPath;
>    src = fetchurl {
>      url    = "https://github.com/wahern/cqueues/archive/rel-20200726.tar.gz";
>      sha256 = "0lhd02ag3r1sxr2hx847rdjkddm04l1vf5234v5cz9bd4kfjw4cy";
>    };
>  
> -  disabled = (lua.luaversion != "5.1");
> +  disabled = (lua.luaversion != "5.2");

Uh, are you sure about this part?
