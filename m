From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bsdgames: fix build
Date: Tue, 31 Dec 2024 02:57:53 +0000
Message-ID: <369352.rc1899891350@nixpkgs.nixlore.dev>
In-Reply-To: <369352.patch.2cb7521505cb@nixpkgs.nixlore.dev>
References: <369352@nixpkgs.nixlore.dev> <369352.patch.2cb7521505cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369352#discussion_r1899891350
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bs/bsdgames/package.nix b/pkgs/by-name/bs/bsdgames/package.nix
> @@ -27,13 +28,44 @@ stdenv.mkDerivation rec {
>    ];
>  
>    patches = [
> -    # Remove UTMPX support on Makefrag file
> -    (fetchurl {
> +    # Follow All patches from http://t2sde.org/packages/bsd-games.html
> +    # May should be removed when the next version

`May be removed in the next version`
