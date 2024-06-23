From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinyfugue: darwin support
Date: Sun, 23 Jun 2024 20:29:39 +0000
Message-ID: <321724.rc1650180671@nixpkgs.nixlore.dev>
In-Reply-To: <321724.rc1650177755@nixpkgs.nixlore.dev>
References: <321724@nixpkgs.nixlore.dev> <321724.rc1650177755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321724#discussion_r1650180671
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/tinyfugue/default.nix b/pkgs/games/tinyfugue/default.nix
> @@ -24,11 +29,16 @@ stdenv.mkDerivation rec {
>      sha256 = "12fra2fdwqj6ilv9wdkc33rkj343rdcf5jyff4yiwywlrwaa2l1p";
>    };
>  
> +  patches = [

Sounds good, thanks for providing the added context, @matteo-pacini, much appreciated.
