From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stalwart-mail: Fix spam-filter missing from `/etc`
Date: Sun, 06 Jul 2025 12:00:33 +0000
Message-ID: <422909.rc2188216919@nixpkgs.nixlore.dev>
In-Reply-To: <422909.rc2188198857@nixpkgs.nixlore.dev>
References: <422909@nixpkgs.nixlore.dev> <422909.rc2188198857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422909#discussion_r2188216919
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stalwart-mail/spam-filter.nix b/pkgs/by-name/st/stalwart-mail/spam-filter.nix
> @@ -0,0 +1,43 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  stdenv,
> +  nix-update-script,
> +}:
> +
> +stdenv.mkDerivation rec {

I believe there are plans to migrate treewide in the future, but I'd say you should use this new pattern for new packages
