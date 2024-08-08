From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.mplhep: 0.3.50 -> 0.3.51
Date: Thu, 08 Aug 2024 14:40:01 +0000
Message-ID: <333145.rc1709661693@nixpkgs.nixlore.dev>
In-Reply-To: <333145.patch.2775782de63f@nixpkgs.nixlore.dev>
References: <333145@nixpkgs.nixlore.dev> <333145.patch.2775782de63f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333145#discussion_r1709661693
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mplhep/default.nix b/pkgs/development/python-modules/mplhep/default.nix
> @@ -17,12 +17,12 @@
>  
>  buildPythonPackage rec {
>    pname = "mplhep";
> -  version = "0.3.50";
> +  version = "0.3.51";
>    format = "pyproject";

```suggestion
  pyproject = true;
```
