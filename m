From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] weblate: address additional review on package and dependencies
Date: Thu, 29 Aug 2024 16:21:14 +0000
Message-ID: <338217.rc1736634356@nixpkgs.nixlore.dev>
In-Reply-To: <338217.r2269407106@nixpkgs.nixlore.dev>
References: <338217@nixpkgs.nixlore.dev> <338217.r2269407106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338217#discussion_r1736634356
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aeidon/default.nix b/pkgs/development/python-modules/aeidon/default.nix
> @@ -13,15 +14,17 @@ buildPythonPackage rec {
> [...]
> -    sha256 = "sha256-qGpGraRZFVaW1Jys24qvfPo5WDg7Q/fhvm44JH8ulVw=";
> +    hash = "sha256-qGpGraRZFVaW1Jys24qvfPo5WDg7Q/fhvm44JH8ulVw=";
>    };
>  
> -  nativeBuildInputs = [
> +  build-system = [
> +    setuptools
>      gettext

That's not the build-system.
