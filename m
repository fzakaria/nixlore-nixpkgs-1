From: "rennsax" <rennsax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xmake: 2.9.4 -> 2.9.5
Date: Fri, 20 Sep 2024 05:57:13 +0000
Message-ID: <343185.rc1768026799@nixpkgs.nixlore.dev>
In-Reply-To: <343185.rc1768015854@nixpkgs.nixlore.dev>
References: <343185@nixpkgs.nixlore.dev> <343185.rc1768015854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343185#discussion_r1768026799
X-GitHub-Login: rennsax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/xmake/default.nix b/pkgs/development/tools/build-managers/xmake/default.nix
> @@ -1,48 +1,30 @@
> [...]
>    };
>  
> -  nativeBuildInputs = [
> -    pkg-config
> -  ];
> -
> -  buildInputs = [
> -    lua

Emmmm, that's an important point.

So I think #342966 should be fixed from tbox and xmake-core-sv?
