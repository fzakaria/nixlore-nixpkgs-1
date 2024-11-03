From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] umoria: unpin from gcc-9
Date: Sun, 03 Nov 2024 09:02:19 +0000
Message-ID: <351467.rc1826925263@nixpkgs.nixlore.dev>
In-Reply-To: <351467.rc1826897444@nixpkgs.nixlore.dev>
References: <351467@nixpkgs.nixlore.dev> <351467.rc1826897444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351467#discussion_r1826925263
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/umoria/default.nix b/pkgs/games/umoria/default.nix
> @@ -21,6 +22,15 @@ gcc9Stdenv.mkDerivation rec {
>      sha256 = "sha256-1j4QkE33UcTzM06qAjk1/PyK5uNA7E/kyDe3bZcFKUM=";
>    };
>  
> +  patches = [

Applied, and a few more hacks on top to get `pkgsLLVM.umoria` build on `linux`.
