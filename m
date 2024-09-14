From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stremio: 4.4.165 -> 4.4.168
Date: Sat, 14 Sep 2024 02:52:02 +0000
Message-ID: <326389.rc1759649540@nixpkgs.nixlore.dev>
In-Reply-To: <326389.patch.b0b0506693d0@nixpkgs.nixlore.dev>
References: <326389@nixpkgs.nixlore.dev> <326389.patch.b0b0506693d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326389#discussion_r1759649540
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/stremio/default.nix b/pkgs/applications/video/stremio/default.nix
> @@ -13,19 +13,19 @@
> [...]
> -  version = "4.4.165";
> +  version = "4.4.168";
>  
>    src = fetchFromGitHub {
>      owner = "Stremio";
>      repo = pname;
> -    rev = "v${version}";
> +    rev = "v${version}-qt6";

The package is called with qt5, does it have to changed? Perhaps you should use the non qt6 tag
 https://github.com/NixOS/nixpkgs/blob/18c09913154dc18b82f707b73a2e45b128316925/pkgs/top-level/all-packages.nix#L12710

https://github.com/Stremio/stremio-shell/commit/b4385fb63b99e8e8ab47d0716355378fdc5de8f0#commitcomment-144853058
https://github.com/Stremio/stremio-shell/issues/380
Another nixpkgs user asked about qt6 but got no replies
