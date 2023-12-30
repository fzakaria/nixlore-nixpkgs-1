From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.asyncsleepiq: 1.4.0 -> 1.4.1
Date: Sat, 30 Dec 2023 23:34:51 +0000
Message-ID: <277798.rc1438748137@nixpkgs.nixlore.dev>
In-Reply-To: <277798.patch.bf72e6ea8da3@nixpkgs.nixlore.dev>
References: <277798@nixpkgs.nixlore.dev> <277798.patch.bf72e6ea8da3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277798#discussion_r1438748137
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/asyncsleepiq/default.nix b/pkgs/development/python-modules/asyncsleepiq/default.nix
> @@ -7,14 +7,14 @@
>  
>  buildPythonPackage rec {
>    pname = "asyncsleepiq";
> -  version = "1.4.0";
> +  version = "1.4.1";
>    format = "setuptools";

```suggestion
  pyproject = true;
```
and put `setuptools` in `nativeBuildInputs`.
