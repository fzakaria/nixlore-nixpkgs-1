From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.jaraco-net: 10.2.0 -> 10.2.3
Date: Tue, 25 Feb 2025 22:43:58 +0000
Message-ID: <385111.rc1970646506@nixpkgs.nixlore.dev>
In-Reply-To: <385111.patch.ee0e5d7a19dc@nixpkgs.nixlore.dev>
References: <385111@nixpkgs.nixlore.dev> <385111.patch.ee0e5d7a19dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385111#discussion_r1970646506
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaraco-net/default.nix b/pkgs/development/python-modules/jaraco-net/default.nix
> @@ -33,7 +33,7 @@
>  
>  buildPythonPackage rec {
>    pname = "jaraco-net";
> -  version = "10.2.0";
> +  version = "10.2.3";
>  
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.9";
```
or remove
