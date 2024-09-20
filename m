From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xmake: 2.9.4 -> 2.9.5
Date: Fri, 20 Sep 2024 11:44:02 +0000
Message-ID: <343185.rc1768455609@nixpkgs.nixlore.dev>
In-Reply-To: <343185.rc1768015854@nixpkgs.nixlore.dev>
References: <343185@nixpkgs.nixlore.dev> <343185.rc1768015854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343185#discussion_r1768455609
X-GitHub-Login: wineee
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

The upstream author said that forking is only for submodules to facilitate git submodules management and fix it to a specific commit. Usually, no code of third-party dependencies will be changed.

https://github.com/xmake-io/xmake/discussions/3107
