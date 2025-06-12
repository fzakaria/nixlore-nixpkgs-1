From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: migrate from pytestFlagsArray to enabledTestPaths (the trivial ones)
Date: Thu, 12 Jun 2025 13:48:53 +0000
Message-ID: <403112.rc2142803245@nixpkgs.nixlore.dev>
In-Reply-To: <403112.rc2142752046@nixpkgs.nixlore.dev>
References: <403112@nixpkgs.nixlore.dev> <403112.rc2142752046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403112#discussion_r2142803245
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/omegaconf/default.nix b/pkgs/development/python-modules/omegaconf/default.nix
> @@ -65,7 +65,7 @@ buildPythonPackage rec {
>  
>    pythonImportsCheck = [ "omegaconf" ];
>  
> -  pytestFlagsArray = [
> +  enabledTestPaths = [
>      "-W"
>      "ignore::DeprecationWarning"
>    ];

Oops! It seems like an overlook when resolving merge conflicts.

I'll drop it.
