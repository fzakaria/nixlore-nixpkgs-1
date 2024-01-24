From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.sphinxemoji: Fix missing propagated dependency on "setuptools"
Date: Wed, 24 Jan 2024 13:20:21 +0000
Message-ID: <282672.rc1464904404@nixpkgs.nixlore.dev>
In-Reply-To: <282672@nixpkgs.nixlore.dev>
References: <282672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282672#discussion_r1464904404
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx-notfound-page/default.nix b/pkgs/development/python-modules/sphinx-notfound-page/default.nix
> @@ -36,6 +37,7 @@ buildPythonPackage rec {
>      sphinx-tabs
>      sphinx-autoapi
>      sphinxemoji
> +    setuptools

I am a bit baffled why all of those are in nativeBuildInputs.

Also according to https://github.com/readthedocs/sphinx-notfound-page/issues/216 setuptools shouldn't be required anymore. 🤔
