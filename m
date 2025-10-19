From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildPython*: support fixed-point arguments
Date: Sun, 19 Oct 2025 10:45:30 +0000
Message-ID: <271387.rc2443247125@nixpkgs.nixlore.dev>
In-Reply-To: <271387.rc1412848440@nixpkgs.nixlore.dev>
References: <271387@nixpkgs.nixlore.dev> <271387.rc1412848440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271387#discussion_r2443247125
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

Even if we are going to drop python2/mk-python-derivation.nix, I have to address the syntax error as they share the same `makeOveridablePythonAttrs` code in `python-packages-base.nix`.
