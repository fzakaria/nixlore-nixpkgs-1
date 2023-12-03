From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildPython*: support fixed-point arguments
Date: Sun, 03 Dec 2023 08:40:45 +0000
Message-ID: <271387.rc1413027197@nixpkgs.nixlore.dev>
In-Reply-To: <271387.rc1412848440@nixpkgs.nixlore.dev>
References: <271387@nixpkgs.nixlore.dev> <271387.rc1412848440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271387#discussion_r1413027197
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/python2/mk-python-derivation.nix b/pkgs/development/interpreters/python/python2/mk-python-derivation.nix
> @@ -26,6 +26,23 @@
>  , eggInstallHook
>  }:
>  
> +let

It's still relevant because it is used by `pypy2.pkgs.buildPython*`. and that PyPy says that they will continue to support PyPy 2, as RPython (the language they use to implement the PyPy interpreter) is essentially a Python 2 subset.
