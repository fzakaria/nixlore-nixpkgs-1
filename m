From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gnome2.gnome_vfs: remove
Date: Thu, 27 Jun 2024 11:37:07 +0000
Message-ID: <322862.rc1656976592@nixpkgs.nixlore.dev>
In-Reply-To: <322862@nixpkgs.nixlore.dev>
References: <322862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322862#discussion_r1656976592
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -36574,10 +36574,6 @@ with pkgs;
>  
>    graphwar = callPackage ../games/graphwar { };
>  
> -  gtetrinet = callPackage ../games/gtetrinet {

here we need an alias entry, too
