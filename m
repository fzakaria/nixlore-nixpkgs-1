From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.bsddb3 : Patch specific test causing build failure for Athena-Nyx cybersecurity roles
Date: Fri, 10 May 2024 08:42:00 +0000
Message-ID: <308157.rc1596465624@nixpkgs.nixlore.dev>
In-Reply-To: <308157.patch.ac6466730f77@nixpkgs.nixlore.dev>
References: <308157@nixpkgs.nixlore.dev> <308157.patch.ac6466730f77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308157#discussion_r1596465624
X-GitHub-Login: fabaff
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

Please keep it one entry per line. Multiple entries per per line can't be sorted in a easy way and reviewing is harder.
