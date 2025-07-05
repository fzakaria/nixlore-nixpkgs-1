From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cfn-changeset-viewer: init at 0.1.0
Date: Sat, 05 Jul 2025 15:28:17 +0000
Message-ID: <410231.rc2187375693@nixpkgs.nixlore.dev>
In-Reply-To: <410231.rc2158093459@nixpkgs.nixlore.dev>
References: <410231@nixpkgs.nixlore.dev> <410231.rc2158093459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410231#discussion_r2187375693
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cf/cfn-changeset-viewer/package.nix b/pkgs/by-name/cf/cfn-changeset-viewer/package.nix
> @@ -0,0 +1,39 @@
> +{
> +  buildNpmPackage,
> +  fetchFromGitHub,
> +  gitUpdater,
> +  lib,
> +  versionCheckHook,

Does it have any effect on the package? Because if not then I prefer to just have it sorted alphabetically
