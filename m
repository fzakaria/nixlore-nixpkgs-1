From: "alkasm" <alkasm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages: init nominal and dependencies
Date: Fri, 06 Jun 2025 15:58:26 +0000
Message-ID: <413747.rc2132455950@nixpkgs.nixlore.dev>
In-Reply-To: <413747.rc2132242596@nixpkgs.nixlore.dev>
References: <413747@nixpkgs.nixlore.dev> <413747.rc2132242596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413747#discussion_r2132455950
X-GitHub-Login: alkasm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/conjure-python-client/default.nix b/pkgs/development/python-modules/conjure-python-client/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  requests,
> +}:
> +buildPythonPackage rec {
> +  version = "3.0.0";
> +  pname = "conjure-python-client";
> +  pyproject = true;
> +
> +  src = fetchPypi {

I had some trouble packaging this from source so went with pypi instead. I can thread those problems here for discussion if it's important to not use pypi.

edit: I guess it is important for running tests!
