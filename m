From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Refactor flashprog
Date: Wed, 06 Mar 2024 17:25:23 +0000
Message-ID: <291897.rc1514891025@nixpkgs.nixlore.dev>
In-Reply-To: <291897.rc1513464633@nixpkgs.nixlore.dev>
References: <291897@nixpkgs.nixlore.dev> <291897.rc1513464633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291897#discussion_r1514891025
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flashprog/package.nix b/pkgs/by-name/fl/flashprog/package.nix
> @@ -2,12 +2,14 @@
> [...]
> +, libgpiod
>  , libjaylink
>  , libusb1
>  , pciutils
>  , pkg-config
>  , stdenv
> +, with_jlink ? true
> +, with_gpio ? true

> Why do we need those options?

It is very typical on Nixpkgs.
