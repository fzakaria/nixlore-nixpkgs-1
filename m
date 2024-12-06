From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libphidget22: 1.20.20240909 -> 1.21.20241122
Date: Fri, 06 Dec 2024 14:46:56 +0000
Message-ID: <362437.rc1873455771@nixpkgs.nixlore.dev>
In-Reply-To: <362437.patch.25888d5201bb@nixpkgs.nixlore.dev>
References: <362437@nixpkgs.nixlore.dev> <362437.patch.25888d5201bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362437#discussion_r1873455771
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libphidget22extra/package.nix b/pkgs/by-name/li/libphidget22extra/package.nix
> @@ -7,15 +7,15 @@
>    libphidget22,
>  }:
>  let
> -  version = "1.20.20240909";
> +  version = libphidget22.version;

Is this a good approach for making sure that they share the same version?
