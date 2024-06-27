From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.dmt-core: init at 2.1.0
Date: Thu, 27 Jun 2024 17:53:42 +0000
Message-ID: <320189.rc1657562228@nixpkgs.nixlore.dev>
In-Reply-To: <320189.rc1656586890@nixpkgs.nixlore.dev>
References: <320189@nixpkgs.nixlore.dev> <320189.rc1656586890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320189#discussion_r1657562228
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dm/dmt-core/package.nix b/pkgs/by-name/dm/dmt-core/package.nix
> @@ -0,0 +1,71 @@
> +{ lib, buildPythonApplication, fetchurl, fetchPypi, pythonPackages }:
> +
> +let
> +  reprint = buildPythonApplication rec {

> The phrasing to use pythonPackages was incorrect, it should've been python3Packages

Yeah, my fault, `pythonPackages` belong in `python2-modules` and `python3Packages` in `python-modules`, I hate whoever came up with that…

Though in general I used "`pythonPackages`" as the generic name for "the relevant `pythonXPackages`"
