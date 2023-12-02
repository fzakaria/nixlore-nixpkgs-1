From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildPython*: support fixed-point arguments
Date: Sat, 02 Dec 2023 18:09:43 +0000
Message-ID: <271387.rc1412848440@nixpkgs.nixlore.dev>
In-Reply-To: <271387@nixpkgs.nixlore.dev>
References: <271387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271387#discussion_r1412848440
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/python2/mk-python-derivation.nix b/pkgs/development/interpreters/python/python2/mk-python-derivation.nix
> @@ -26,6 +26,23 @@
>  , eggInstallHook
>  }:
>  
> +let

I am not sure about this but we could we just not add support for python 2 to move it closer to removal?
