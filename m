From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mdutils: 1.6.0 -> 1.7.0
Date: Thu, 12 Jun 2025 15:25:50 +0000
Message-ID: <416155.rc2143056382@nixpkgs.nixlore.dev>
In-Reply-To: <416155.patch.a931cada2acc@nixpkgs.nixlore.dev>
References: <416155@nixpkgs.nixlore.dev> <416155.patch.a931cada2acc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416155#discussion_r2143056382
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mdutils/default.nix b/pkgs/development/python-modules/mdutils/default.nix
> @@ -7,14 +7,14 @@
>  
>  buildPythonPackage rec {
>    pname = "mdutils";
> -  version = "1.6.0";
> +  version = "1.7.0";
>    format = "setuptools";

```suggestion
  pyproject = true;
```
and set `build-system = [ setuptools ]`
