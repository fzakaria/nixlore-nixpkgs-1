From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] luajit: adjust defaults LUA_(C)PATH
Date: Mon, 11 Mar 2024 15:11:12 +0000
Message-ID: <286822.rc1519888445@nixpkgs.nixlore.dev>
In-Reply-To: <286822.rc1515282855@nixpkgs.nixlore.dev>
References: <286822@nixpkgs.nixlore.dev> <286822.rc1515282855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286822#discussion_r1519888445
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/luajit/default.nix b/pkgs/development/interpreters/luajit/default.nix
> @@ -98,6 +103,7 @@ stdenv.mkDerivation rec {
>      "DEFAULT_CC=cc"
>      "CROSS=${stdenv.cc.targetPrefix}"
>      "HOST_CC=${buildStdenv.cc}/bin/cc"
> +    "LUA_ROOT=$out"

resolved.
