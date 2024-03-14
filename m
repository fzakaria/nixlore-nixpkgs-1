From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.msldap: 0.5.9 -> 0.5.10
Date: Thu, 14 Mar 2024 01:28:50 +0000
Message-ID: <295743.rc1524092585@nixpkgs.nixlore.dev>
In-Reply-To: <295743.patch.ed25aae785ab@nixpkgs.nixlore.dev>
References: <295743@nixpkgs.nixlore.dev> <295743.patch.ed25aae785ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295743#discussion_r1524092585
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/msldap/default.nix b/pkgs/development/python-modules/msldap/default.nix
> @@ -14,14 +14,14 @@
>  
>  buildPythonPackage rec {
>    pname = "msldap";
> -  version = "0.5.9";
> +  version = "0.5.10";
>    format = "setuptools";

```suggestion
  pyproject = true;
```
