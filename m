From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pywebcopy: init at 7.0.2
Date: Wed, 31 Jul 2024 11:14:39 +0000
Message-ID: <331157.rc1698335281@nixpkgs.nixlore.dev>
In-Reply-To: <331157.rc1698239839@nixpkgs.nixlore.dev>
References: <331157@nixpkgs.nixlore.dev> <331157.rc1698239839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331157#discussion_r1698335281
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pywebcopy/default.nix b/pkgs/development/python-modules/pywebcopy/default.nix
> @@ -0,0 +1,43 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  python3,
> +  python3Packages,
> +  pytestCheckHook,

Why doing this if the building still works with no adding those deps that are retrieved from `python3Packages`?
