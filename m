From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vencloud: init at 0.0.1; nixos/vencloud: init
Date: Sat, 17 Jan 2026 21:37:38 +0000
Message-ID: <374132.rc2701642001@nixpkgs.nixlore.dev>
In-Reply-To: <374132.rc2701515169@nixpkgs.nixlore.dev>
References: <374132@nixpkgs.nixlore.dev> <374132.rc2701515169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374132#discussion_r2701642001
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vencloud/package.nix b/pkgs/by-name/ve/vencloud/package.nix
> @@ -0,0 +1,37 @@
> +{
> +  lib,
> +  nixosTests,
> +  buildGoModule,
> +  fetchFromGitHub,
> +  nix-update-script,
> +}:
> +buildGoModule rec {

I think it's fine for now, later on you can always migrate.
