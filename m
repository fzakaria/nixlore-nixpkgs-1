From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mxisd: remove module
Date: Thu, 11 Jul 2024 00:42:56 +0000
Message-ID: <326149.rc1673248356@nixpkgs.nixlore.dev>
In-Reply-To: <326149.patch.ebda20cc6bdc@nixpkgs.nixlore.dev>
References: <326149@nixpkgs.nixlore.dev> <326149.patch.ebda20cc6bdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326149#discussion_r1673248356
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9662,8 +9662,6 @@ with pkgs;
>  
>    kzipmix = pkgsi686Linux.callPackage ../tools/compression/kzipmix { };
>  
> -  ma1sd = callPackage ../servers/ma1sd { };

Add a throw for the attribute in pkgs/top-level/aliases.nix
