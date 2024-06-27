From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gnome2.gnome_vfs: remove
Date: Thu, 27 Jun 2024 11:36:07 +0000
Message-ID: <322862.rc1656975525@nixpkgs.nixlore.dev>
In-Reply-To: <322862@nixpkgs.nixlore.dev>
References: <322862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322862#discussion_r1656975525
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -29939,10 +29939,6 @@ with pkgs;
>  
>    coreth = callPackage ../applications/networking/coreth { };
>  
> -  coriander = callPackage ../applications/video/coriander {

Please add an alias entry for this
