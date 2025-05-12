From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyzstd: 0.16.2 -> 0.17.0
Date: Mon, 12 May 2025 17:05:44 +0000
Message-ID: <406283.rc2085103988@nixpkgs.nixlore.dev>
In-Reply-To: <406283.patch.269f7b0e85ef@nixpkgs.nixlore.dev>
References: <406283@nixpkgs.nixlore.dev> <406283.patch.269f7b0e85ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406283#discussion_r2085103988
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyzstd/default.nix b/pkgs/development/python-modules/pyzstd/default.nix
> @@ -25,8 +28,17 @@ buildPythonPackage rec {
> [...]
> 
> +  dependencies = [
> +    typing-extensions
> +  ];
> +
>    nativeBuildInputs = [
>      setuptools
> +    pythonRelaxDepsHook

```suggestion
```
People seem unwilling to make changes here so let me emphasize that this is always present for Python packages.
