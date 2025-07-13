From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] treewide: modernize Python package pytest flags and move away from `pytestFlagsArray`
Date: Sun, 13 Jul 2025 11:57:33 +0000
Message-ID: <424782.rc2203365864@nixpkgs.nixlore.dev>
In-Reply-To: <424782.patch.624897829bf5@nixpkgs.nixlore.dev>
References: <424782@nixpkgs.nixlore.dev> <424782.patch.624897829bf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424782#discussion_r2203365864
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/starkbank-ecdsa/default.nix b/pkgs/development/python-modules/starkbank-ecdsa/default.nix
> @@ -26,11 +26,14 @@ buildPythonPackage rec {
>      cd tests
>    '';
>  
> -  pytestFlagsArray = [
> -    "-v"
> +  enabledTestPaths = [
>      "*.py"
>    ];

(same here wrt to globs)
