From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freecad: fix build
Date: Sat, 13 Jul 2024 01:34:05 +0000
Message-ID: <326595.rc1676649498@nixpkgs.nixlore.dev>
In-Reply-To: <326595.rc1676424065@nixpkgs.nixlore.dev>
References: <326595@nixpkgs.nixlore.dev> <326595.rc1676424065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326595#discussion_r1676649498
X-GitHub-Login: squalus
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

This change doesn't seem to produce the correct result. It continues to use the newer python312Packages.
