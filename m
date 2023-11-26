From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spacedrive: init at 0.1.4
Date: Sun, 26 Nov 2023 18:13:56 +0000
Message-ID: <270121.rc1405454367@nixpkgs.nixlore.dev>
In-Reply-To: <270121.rc1405427543@nixpkgs.nixlore.dev>
References: <270121@nixpkgs.nixlore.dev> <270121.rc1405427543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270121#discussion_r1405454367
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spacedrive/package.nix b/pkgs/by-name/sp/spacedrive/package.nix
> @@ -0,0 +1,39 @@
> +{ lib
> +, appimageTools
> +, fetchurl
> +, pkgs
> +}:
> +
> +let
> +  name = "spacedrive";

@pbsds - We need the variable name as it is the one deciding the name for the binary, so I've kept it, else the binary would be named `spacedrive-0.1.4`.
