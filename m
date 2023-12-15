From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kde/frameworks: 5.112 -> 5.113
Date: Fri, 15 Dec 2023 19:29:25 +0000
Message-ID: <274512.rc1428397514@nixpkgs.nixlore.dev>
In-Reply-To: <274512.patch.217f80780d83@nixpkgs.nixlore.dev>
References: <274512@nixpkgs.nixlore.dev> <274512.patch.217f80780d83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274512#discussion_r1428397514
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kde-frameworks/default.nix b/pkgs/development/libraries/kde-frameworks/default.nix
> @@ -120,7 +120,8 @@ let
>        kwindowsystem = callPackage ./kwindowsystem {};
>        modemmanager-qt = callPackage ./modemmanager-qt.nix {};
>        networkmanager-qt = callPackage ./networkmanager-qt.nix {};
> -      oxygen-icons5 = callPackage ./oxygen-icons5.nix {};
> +      oxygen-icons = callPackage ./oxygen-icons.nix {};
> +      oxygen-icons5 = oxygen-icons;

there's no alias section unfortunately
