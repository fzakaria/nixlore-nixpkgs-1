From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayqt: init at 0.2.0
Date: Tue, 06 Feb 2024 09:40:52 +0000
Message-ID: <263965.rc1479481265@nixpkgs.nixlore.dev>
In-Reply-To: <263965.rc1479399057@nixpkgs.nixlore.dev>
References: <263965@nixpkgs.nixlore.dev> <263965.rc1479399057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263965#discussion_r1479481265
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/qt6-packages.nix b/pkgs/top-level/qt6-packages.nix
> @@ -90,6 +90,8 @@ makeScopeWithSplicing' {
>  
>    waylib = callPackage ../development/libraries/waylib { };
>  
> +  wayqt = callPackage ../development/libraries/wayqt { };

This RFC only addresses the top-level attribute namespace, but this is a qt library, we need it to be built for every qt version in `qt6-packages.nix`
