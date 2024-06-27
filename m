From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.dmt-core: init at 2.1.0
Date: Thu, 27 Jun 2024 07:19:21 +0000
Message-ID: <320189.rc1656589522@nixpkgs.nixlore.dev>
In-Reply-To: <320189.rc1656583972@nixpkgs.nixlore.dev>
References: <320189@nixpkgs.nixlore.dev> <320189.rc1656583972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320189#discussion_r1656589522
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dm/dmt-core/package.nix b/pkgs/by-name/dm/dmt-core/package.nix
> @@ -0,0 +1,71 @@
> +{ lib, buildPythonApplication, fetchurl, fetchPypi, pythonPackages }:

also, `buildPythonApplication` comes from `python3Packages`, so shouldn't be passed in as a separate arg.
