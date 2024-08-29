From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] weblate: address additional review on package and dependencies
Date: Thu, 29 Aug 2024 16:44:35 +0000
Message-ID: <338217.rc1736690504@nixpkgs.nixlore.dev>
In-Reply-To: <338217.rc1736634811@nixpkgs.nixlore.dev>
References: <338217@nixpkgs.nixlore.dev> <338217.rc1736634811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338217#discussion_r1736690504
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aeidon/default.nix b/pkgs/development/python-modules/aeidon/default.nix
> @@ -35,11 +38,14 @@ buildPythonPackage rec {
>    nativeCheckInputs = [
>      pytestCheckHook
>      charset-normalizer
> +    flake8

We don't care how the code is formatted.
