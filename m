From: "mdmintz" <mdmintz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] python312Packages.nose: fix build
Date: Wed, 10 Jul 2024 18:52:06 +0000
Message-ID: <325968.rc1672792529@nixpkgs.nixlore.dev>
In-Reply-To: <325968.rc1671966590@nixpkgs.nixlore.dev>
References: <325968@nixpkgs.nixlore.dev> <325968.rc1671966590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325968#discussion_r1672792529
X-GitHub-Login: mdmintz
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

Hopefully all is set on the `pynose` side from https://github.com/mdmintz/pynose/issues/33#issuecomment-2221149163. Let me know if anything else!
