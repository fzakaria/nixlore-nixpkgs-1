From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.dmt-core: init at 2.1.0
Date: Thu, 27 Jun 2024 13:04:52 +0000
Message-ID: <320189.rc1657102898@nixpkgs.nixlore.dev>
In-Reply-To: <320189.rc1656586890@nixpkgs.nixlore.dev>
References: <320189@nixpkgs.nixlore.dev> <320189.rc1656586890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320189#discussion_r1657102898
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dm/dmt-core/package.nix b/pkgs/by-name/dm/dmt-core/package.nix
> @@ -0,0 +1,71 @@
> +{ lib, buildPythonApplication, fetchurl, fetchPypi, pythonPackages }:
> +
> +let
> +  reprint = buildPythonApplication rec {

Never said anything about an overlay, overlays are for when you can't just modify nixpkgs itself - but we are in the nixpkgs repo, we can modify nixpkgs itself.

I'm saying these are probably best packaged in separate files.

And as they are modules, not applications, we'd not use pkgs/by-name for those, nor buildPythonApplication.
