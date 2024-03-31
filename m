From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update python packages
Date: Sun, 31 Mar 2024 14:24:20 +0000
Message-ID: <300481.rc1545695119@nixpkgs.nixlore.dev>
In-Reply-To: <300481.patch.643c4da95ec3@nixpkgs.nixlore.dev>
References: <300481@nixpkgs.nixlore.dev> <300481.patch.643c4da95ec3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300481#discussion_r1545695119
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jsonpath-python/default.nix b/pkgs/development/python-modules/jsonpath-python/default.nix
> @@ -0,0 +1,39 @@
> +{ lib
> +, buildPythonPackage
> +, fetchFromGitHub
> +, setuptools
> +, wheel

```suggestion
```
