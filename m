From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scopehal-apps: init at 0-unstable-2024-08-22
Date: Fri, 30 Aug 2024 08:28:57 +0000
Message-ID: <336646.rc1738199710@nixpkgs.nixlore.dev>
In-Reply-To: <336646.patch.30a4e6db2a30@nixpkgs.nixlore.dev>
References: <336646@nixpkgs.nixlore.dev> <336646.patch.30a4e6db2a30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336646#discussion_r1738199710
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ff/ffts/package.nix b/pkgs/by-name/ff/ffts/package.nix
> @@ -0,0 +1,41 @@
> +{
> +  stdenv,
> +  lib,
> +  cmake,
> +  git,
> +  fetchFromGitHub,

Please fix styling here, you may use `nixpkgs-fmt` to format the file.
You can also use https://github.com/jtojnar/nixpkgs-hammering as a linter.
