From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freecad: fix build
Date: Sat, 13 Jul 2024 03:15:37 +0000
Message-ID: <326595.rc1676697674@nixpkgs.nixlore.dev>
In-Reply-To: <326595.rc1676424065@nixpkgs.nixlore.dev>
References: <326595@nixpkgs.nixlore.dev> <326595.rc1676424065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326595#discussion_r1676697674
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freecad/package.nix b/pkgs/by-name/fr/freecad/package.nix
> @@ -21,7 +21,7 @@
>  , ode
>  , opencascade-occt_7_6
>  , pkg-config
> -, python3Packages
> +, python311Packages

Yes, it would not work because `callPackage` provides `python3Packages`. Your current version is fine.
