From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.benchopt: init at 1.6.0
Date: Thu, 01 May 2025 06:27:52 +0000
Message-ID: <401838.rc2069898817@nixpkgs.nixlore.dev>
In-Reply-To: <401838.patch.5de616177140@nixpkgs.nixlore.dev>
References: <401838@nixpkgs.nixlore.dev> <401838.patch.5de616177140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401838#discussion_r2069898817
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/benchopt/default.nix b/pkgs/development/python-modules/benchopt/default.nix
> @@ -0,0 +1,94 @@
> +{
> +  buildPythonPackage,
> +  fetchPypi,
> +  lib,
> +  pytestCheckHook,

Please move this in its own category , it should not be there, usually it is at the end of the list.
