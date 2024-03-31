From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update python packages
Date: Sun, 31 Mar 2024 14:24:07 +0000
Message-ID: <300481.rc1545695096@nixpkgs.nixlore.dev>
In-Reply-To: <300481.patch.d8520aa990c1@nixpkgs.nixlore.dev>
References: <300481@nixpkgs.nixlore.dev> <300481.patch.d8520aa990c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300481#discussion_r1545695096
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-iso639/default.nix b/pkgs/development/python-modules/python-iso639/default.nix
> @@ -0,0 +1,38 @@
> +{ lib
> +, buildPythonPackage
> +, fetchFromGitHub
> +, setuptools
> +, wheel

```suggestion
```
