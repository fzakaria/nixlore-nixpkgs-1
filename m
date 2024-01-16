From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyosmium: fix build
Date: Tue, 16 Jan 2024 20:46:20 +0000
Message-ID: <281389.rc1454011672@nixpkgs.nixlore.dev>
In-Reply-To: <281389.patch.0351ba003f49@nixpkgs.nixlore.dev>
References: <281389@nixpkgs.nixlore.dev> <281389.patch.0351ba003f49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281389#discussion_r1454011672
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyosmium/default.nix b/pkgs/development/python-modules/pyosmium/default.nix
> @@ -64,6 +57,8 @@ buildPythonPackage rec {
>    nativeCheckInputs = [
>      pytestCheckHook
>      shapely
> +    werkzeug
> +    pytest-httpserver

Alphabetical order is usually preferred.
```suggestion
    pytest-httpserver
    pytestCheckHook
    shapely
    werkzeug
```
