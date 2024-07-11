From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyuv: remove disabled, it builds fine on python 3.12
Date: Thu, 11 Jul 2024 10:37:21 +0000
Message-ID: <326271.rc1673798138@nixpkgs.nixlore.dev>
In-Reply-To: <326271.patch.dcd6d929fc42@nixpkgs.nixlore.dev>
References: <326271@nixpkgs.nixlore.dev> <326271.patch.dcd6d929fc42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326271#discussion_r1673798138
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyuv/default.nix b/pkgs/development/python-modules/pyuv/default.nix
> @@ -11,7 +10,6 @@ buildPythonPackage rec {
>    pname = "pyuv";
>    version = "1.4.0";
>    format = "setuptools";

```suggestion
  pyproject = true;
```
