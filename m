From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ricochet: remove, outdated
Date: Mon, 26 Feb 2024 00:07:22 +0000
Message-ID: <291452.rc1501929981@nixpkgs.nixlore.dev>
In-Reply-To: <291452.patch.466073ebd409@nixpkgs.nixlore.dev>
References: <291452@nixpkgs.nixlore.dev> <291452.patch.466073ebd409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291452#discussion_r1501929981
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -34799,10 +34799,6 @@ with pkgs;
>  
>    rgp = libsForQt5.callPackage ../development/tools/rgp { };
>  
> -  ricochet = libsForQt5.callPackage ../applications/networking/instant-messengers/ricochet {

Fill `aliases.nix` accordingly.
