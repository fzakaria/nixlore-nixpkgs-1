From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] epson-escpr2: add archlinux patch for gcc14 compatibility
Date: Wed, 11 Dec 2024 12:38:16 +0000
Message-ID: <363259.rc1880125051@nixpkgs.nixlore.dev>
In-Reply-To: <363259.patch.e6269eaa81d7@nixpkgs.nixlore.dev>
References: <363259@nixpkgs.nixlore.dev> <363259.patch.e6269eaa81d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363259#discussion_r1880125051
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ep/epson-escpr2/package.nix b/pkgs/by-name/ep/epson-escpr2/package.nix
> @@ -37,6 +37,13 @@ stdenv.mkDerivation rec {
>      cpio
>    ];
>  
> +  patches = [
> +    (fetchurl {

Would be nice to add a brief comment on why this exists. Otherwise lgtm.
