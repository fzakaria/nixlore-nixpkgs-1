From: "mguentner" <mguentner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mxisd: remove module
Date: Thu, 11 Jul 2024 16:02:11 +0000
Message-ID: <326149.rc1674286453@nixpkgs.nixlore.dev>
In-Reply-To: <326149.rc1673248356@nixpkgs.nixlore.dev>
References: <326149@nixpkgs.nixlore.dev> <326149.rc1673248356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326149#discussion_r1674286453
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9662,8 +9662,6 @@ with pkgs;
>  
>    kzipmix = pkgsi686Linux.callPackage ../tools/compression/kzipmix { };
>  
> -  ma1sd = callPackage ../servers/ma1sd { };

Done
