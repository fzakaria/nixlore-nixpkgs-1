From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kuyen-icons: init at 2.0, antu-icons: init at 2.0
Date: Wed, 05 Nov 2025 03:59:37 +0000
Message-ID: <396633.rc2492827467@nixpkgs.nixlore.dev>
In-Reply-To: <396633.rc2384739349@nixpkgs.nixlore.dev>
References: <396633@nixpkgs.nixlore.dev> <396633.rc2384739349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396633#discussion_r2492827467
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/antu-icons/package.nix b/pkgs/by-name/an/antu-icons/package.nix
> @@ -0,0 +1,40 @@
> +{
> +  lib,
> +  stdenvNoCC,
> +  fetchFromGitLab,
> +  hicolor-icon-theme,
> +}:
> +
> +stdenvNoCC.mkDerivation rec {

good catch!
