From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.contexttimer: unstable-2019-03-30 -> 2024-09-05
Date: Mon, 26 May 2025 06:45:03 +0000
Message-ID: <410914.rc2106665181@nixpkgs.nixlore.dev>
In-Reply-To: <410914.patch.31c672e5885b@nixpkgs.nixlore.dev>
References: <410914@nixpkgs.nixlore.dev> <410914.patch.31c672e5885b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410914#discussion_r2106665181
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/contexttimer/default.nix b/pkgs/development/python-modules/contexttimer/default.nix
> @@ -1,47 +1,45 @@
> [...]
>  
>  buildPythonPackage {
>    pname = "contexttimer";
> -  version = "unstable-2019-03-30";
> -  format = "setuptools";
> -
> -  disabled = pythonAtLeast "3.12";
> +  version = "unstable-2024-09-05";

This doesn't follow https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning.
