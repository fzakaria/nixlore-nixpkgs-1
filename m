From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vencloud: init at 0.0.1; nixos/vencloud: init
Date: Sat, 17 Jan 2026 20:37:50 +0000
Message-ID: <374132.rc2701515169@nixpkgs.nixlore.dev>
In-Reply-To: <374132.patch.d6b66eabf930@nixpkgs.nixlore.dev>
References: <374132@nixpkgs.nixlore.dev> <374132.patch.d6b66eabf930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374132#discussion_r2701515169
X-GitHub-Login: Hythera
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

(Not-pick) You could use `finalAttrs` (see #315337), but this is optional.
