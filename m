From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.freertos-gdb: 1.0.3 -> 1.0.4
Date: Tue, 11 Feb 2025 05:21:30 +0000
Message-ID: <380983.rc1950247821@nixpkgs.nixlore.dev>
In-Reply-To: <380983.patch.dd7ee41e1111@nixpkgs.nixlore.dev>
References: <380983@nixpkgs.nixlore.dev> <380983.patch.dd7ee41e1111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380983#discussion_r1950247821
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/freertos-gdb/default.nix b/pkgs/development/python-modules/freertos-gdb/default.nix
> @@ -6,11 +6,11 @@
>  
>  buildPythonPackage rec {
>    pname = "freertos-gdb";
> -  version = "1.0.3";
> +  version = "1.0.4";
>  
>    src = fetchPypi {

```suggestion
  version = "1.0.4";
  pyproject = true;

  src = fetchPypi {
```
and specify `build-system`.
