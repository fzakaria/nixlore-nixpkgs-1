From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] present: fix crash caused by dependency
Date: Sun, 03 May 2026 18:19:49 +0000
Message-ID: <348837.rc3178555586@nixpkgs.nixlore.dev>
In-Reply-To: <348837.patch.55cabd03a04f@nixpkgs.nixlore.dev>
References: <348837@nixpkgs.nixlore.dev> <348837.patch.55cabd03a04f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348837#discussion_r3178555586
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/present/default.nix b/pkgs/misc/present/default.nix
> @@ -14,7 +25,7 @@ python3Packages.buildPythonPackage rec {
>      pyyaml
>      pyfiglet
>      asciimatics
> -    mistune
> +    mistune_2

```suggestion
    mistune
```
You should use `overrideScope`: https://github.com/NixOS/nixpkgs/pull/516183
