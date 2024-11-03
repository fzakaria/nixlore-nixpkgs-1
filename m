From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] umoria: unpin from gcc-9
Date: Sun, 03 Nov 2024 03:48:10 +0000
Message-ID: <351467.rc1826897444@nixpkgs.nixlore.dev>
In-Reply-To: <351467@nixpkgs.nixlore.dev>
References: <351467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351467#discussion_r1826897444
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/umoria/default.nix b/pkgs/games/umoria/default.nix
> @@ -21,6 +22,15 @@ gcc9Stdenv.mkDerivation rec {
>      sha256 = "sha256-1j4QkE33UcTzM06qAjk1/PyK5uNA7E/kyDe3bZcFKUM=";
>    };
>  
> +  patches = [

https://github.com/dungeons-of-moria/umoria/commit/f294e5880cd21d25c11eee820d629f4ff504ad10 this commit will restore darwin support
Should apply cleanly
