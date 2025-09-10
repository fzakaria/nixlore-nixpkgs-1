From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] suspicious-package: init at 4.6
Date: Wed, 10 Sep 2025 13:30:02 +0000
Message-ID: <371292.rc2336776258@nixpkgs.nixlore.dev>
In-Reply-To: <371292.rc1964584546@nixpkgs.nixlore.dev>
References: <371292@nixpkgs.nixlore.dev> <371292.rc1964584546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371292#discussion_r2336776258
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/suspicious-package/package.nix b/pkgs/by-name/su/suspicious-package/package.nix
> @@ -0,0 +1,45 @@
> +{
> +  lib,
> +  fetchurl,
> +  stdenv,

Ok let's keep it this way.
