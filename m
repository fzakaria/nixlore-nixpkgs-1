From: "hakan-demirli" <hakan-demirli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xremap: init at 0.10.10
Date: Thu, 24 Apr 2025 22:17:33 +0000
Message-ID: <383512.rc2059316064@nixpkgs.nixlore.dev>
In-Reply-To: <383512.rc2053905255@nixpkgs.nixlore.dev>
References: <383512@nixpkgs.nixlore.dev> <383512.rc2053905255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383512#discussion_r2059316064
X-GitHub-Login: hakan-demirli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xr/xremap/package.nix b/pkgs/by-name/xr/xremap/package.nix
> @@ -0,0 +1,48 @@
> +{
> +  lib,
> +  rustPlatform,
> +  fetchFromGitHub,
> +  pkg-config,
> +  x11Support ? false,

@LordMZTE 

I have added `variants` of xremap like pkgs.xremap.gnome etc.

However, [emacs](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/applications/editors/emacs/default.nix) use `lib.makeScope pkgs.newScope{}` to add multiple variants like `emacs-nox` 

I couldnt grasp how it works so I couldnt use it but if it is the desired implementation I will implement it later.
