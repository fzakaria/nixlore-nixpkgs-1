From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immersed: 10.5.0 -> 10.6.0
Date: Mon, 13 Jan 2025 00:39:41 +0000
Message-ID: <368996.rc1912579033@nixpkgs.nixlore.dev>
In-Reply-To: <368996.rc1899401409@nixpkgs.nixlore.dev>
References: <368996@nixpkgs.nixlore.dev> <368996.rc1899401409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368996#discussion_r1912579033
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immersed/package.nix b/pkgs/by-name/im/immersed/package.nix
> @@ -7,16 +7,20 @@
> [...]
> +  version = "10.6.0";
>  
>    sources = rec {
>      x86_64-linux = {
> -      url = "https://web.archive.org/web/20240909144905if_/https://static.immersed.com/dl/Immersed-x86_64.AppImage";
> -      hash = "sha256-/fc/URYJZftZPyVicmZjyvcGPLaHrnlsrERlQFN5E98=";
> +      url = "https://web.archive.org/web/20241229041449/https://static.immersed.com/dl/Immersed-x86_64.AppImage";
> +      hash = "sha256-PUV3Nt2HpFZkJ7dof2gjC1Ayey0HYRoG2dZqTZQgDpo=";

Can repro. Re-evaluated all the hashes, it appears to just be that one.
