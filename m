From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] python312Packages.nose: fix build
Date: Wed, 10 Jul 2024 10:18:49 +0000
Message-ID: <325968.rc1672012495@nixpkgs.nixlore.dev>
In-Reply-To: <325968.rc1671966590@nixpkgs.nixlore.dev>
References: <325968@nixpkgs.nixlore.dev> <325968.rc1671966590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325968#discussion_r1672012495
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nose/0002-nose-python-3.12-fixes.patch b/pkgs/development/python-modules/nose/0002-nose-python-3.12-fixes.patch
> @@ -0,0 +1,293 @@
> [...]
> + 
> ++################################################################################
> ++# BEGIN IMPORTLIB SHIMS
> ++################################################################################
> ++
> ++# Adapted from CPython 3.11.
> ++# Licensed under the PSLv2.
> ++# https://github.com/python/cpython/blob/3.11/LICENSE

Done, thanks!
