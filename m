From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fdroidserver: unstable-2023-10-23 -> 2.2.2
Date: Sun, 26 May 2024 08:04:48 +0000
Message-ID: <314774.rc1615101027@nixpkgs.nixlore.dev>
In-Reply-To: <314774.patch.d9859c08d9ed@nixpkgs.nixlore.dev>
References: <314774@nixpkgs.nixlore.dev> <314774.patch.d9859c08d9ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314774#discussion_r1615101027
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/fdroidserver/default.nix b/pkgs/development/tools/fdroidserver/default.nix
> @@ -22,21 +20,25 @@
> [...]
>  , yamllint
>  }:
>  
>  buildPythonApplication rec {
>    pname = "fdroidserver";
> -  version = "unstable-2023-10-23";
> -  format = "setuptools";
> +  version = "2.2.2";

This is mostly a downgrade and breaks the format function. Please update to 2.3a1 instead. We shuold also update androguard to 4.1 maybe with an override.
