From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.yarl: 1.13.1 -> 1.18.0
Date: Wed, 27 Nov 2024 20:35:01 +0000
Message-ID: <359444.rc1861219510@nixpkgs.nixlore.dev>
In-Reply-To: <359444.r2465910960@nixpkgs.nixlore.dev>
References: <359444@nixpkgs.nixlore.dev> <359444.r2465910960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359444#discussion_r1861219510
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-codspeed/default.nix b/pkgs/development/python-modules/pytest-codspeed/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +  buildInput = [ pytest ];
> +
> +  dependencies = [
> +    cffi
> +    filelock
> +    importlib-metadata
> +    rich
> +    setuptools

```suggestion
```
Afaict this isn't used. Might be worth filing an upstream PR.
