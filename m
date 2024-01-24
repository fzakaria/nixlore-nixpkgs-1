From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.sphinxemoji: Fix missing propagated dependency on "setuptools"
Date: Wed, 24 Jan 2024 20:53:53 +0000
Message-ID: <282672.rc1465525120@nixpkgs.nixlore.dev>
In-Reply-To: <282672.rc1464904404@nixpkgs.nixlore.dev>
References: <282672@nixpkgs.nixlore.dev> <282672.rc1464904404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282672#discussion_r1465525120
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx-notfound-page/default.nix b/pkgs/development/python-modules/sphinx-notfound-page/default.nix
> @@ -36,6 +37,7 @@ buildPythonPackage rec {
>      sphinx-tabs
>      sphinx-autoapi
>      sphinxemoji
> +    setuptools

As of your link, yes, sphinx-notfound-page do not need setuptools, but sphinxemoji does. Fixed that.
