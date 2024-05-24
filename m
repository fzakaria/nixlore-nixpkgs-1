From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.wallbox: 0.6.0 -> 0.7.0
Date: Fri, 24 May 2024 06:12:01 +0000
Message-ID: <314187.rc1612871211@nixpkgs.nixlore.dev>
In-Reply-To: <314187.patch.3b72de99ab61@nixpkgs.nixlore.dev>
References: <314187@nixpkgs.nixlore.dev> <314187.patch.3b72de99ab61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314187#discussion_r1612871211
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wallbox/default.nix b/pkgs/development/python-modules/wallbox/default.nix
> @@ -10,14 +10,14 @@
>  
>  buildPythonPackage rec {
>    pname = "wallbox";
> -  version = "0.6.0";
> +  version = "0.7.0";
>    format = "setuptools";

```suggestion
  pyproject = true;
```
