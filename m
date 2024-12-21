From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] buildPythonPackage, buildPythonApplication: support `__structuredAttrs = true`
Date: Sat, 21 Dec 2024 23:45:39 +0000
Message-ID: <347194.rc1894704182@nixpkgs.nixlore.dev>
In-Reply-To: <347194.rc1818179248@nixpkgs.nixlore.dev>
References: <347194@nixpkgs.nixlore.dev> <347194.rc1818179248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347194#discussion_r1894704182
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cmsdials/default.nix b/pkgs/development/python-modules/cmsdials/default.nix
> @@ -11,6 +11,8 @@
>  }:
>  
>  buildPythonPackage rec {
> +  __structuredAttrs = true;
> +

Now I choose `python3Packages.conda` for `makeWrapperArgs` and `python3Packages.tensorflow` for `setupPyGlobalFlags`
