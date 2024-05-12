From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.bsddb3 : Patch specific test causing build failure for Athena-Nyx cybersecurity roles
Date: Sun, 12 May 2024 05:21:29 +0000
Message-ID: <308157.rc1597554019@nixpkgs.nixlore.dev>
In-Reply-To: <308157.rc1596465624@nixpkgs.nixlore.dev>
References: <308157@nixpkgs.nixlore.dev> <308157.rc1596465624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308157#discussion_r1597554019
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scrapy/default.nix b/pkgs/development/python-modules/scrapy/default.nix
> @@ -1,35 +1,8 @@
> [...]
> -, w3lib
> -, zope-interface
> -}:
> +{ lib, stdenv, botocore, buildPythonPackage, cryptography, cssselect, fetchPypi
> +, glibcLocales, installShellFiles, itemadapter, itemloaders, jmespath, lxml
> +, fetchpatch, packaging, parsel, pexpect, protego, pydispatcher, pyopenssl
> +, pytestCheckHook, pythonOlder, queuelib, service-identity, setuptools, sybil
> +, testfixtures, tldextract, twisted, w3lib, zope-interface }:

Thanks, we'll keep this in mind, nixfmt just did what are its current default at the moment.
