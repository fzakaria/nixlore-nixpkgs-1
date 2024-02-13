From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hyprland, vesktop, gtkclipblock: avoid gcc13 stdenv
Date: Tue, 13 Feb 2024 21:31:37 +0000
Message-ID: <288481.rc1488610631@nixpkgs.nixlore.dev>
In-Reply-To: <288481.rc1488477645@nixpkgs.nixlore.dev>
References: <288481@nixpkgs.nixlore.dev> <288481.rc1488477645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288481#discussion_r1488610631
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8965,7 +8960,7 @@ with pkgs;
>  
>    gtdialog = callPackage ../development/libraries/gtdialog { };
>  
> -  gtkclipblock = callPackage ../by-name/gt/gtkclipblock/package.nix { stdenv = gcc13Stdenv; };
> +  gtkclipblock = callPackage ../by-name/gt/gtkclipblock/package.nix { };

That makes sense. Thank you!

Dropped empty definition for two packages.
