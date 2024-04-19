From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ducc0: 0.33.0 -> 0.34.0
Date: Fri, 19 Apr 2024 14:06:23 +0000
Message-ID: <305270.rc1572433413@nixpkgs.nixlore.dev>
In-Reply-To: <305270.patch.22e2e4f9eb4c@nixpkgs.nixlore.dev>
References: <305270@nixpkgs.nixlore.dev> <305270.patch.22e2e4f9eb4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305270#discussion_r1572433413
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ducc0/default.nix b/pkgs/development/python-modules/ducc0/default.nix
> @@ -2,7 +2,7 @@
>  
>  buildPythonPackage rec {
>    pname = "ducc0";
> -  version = "0.33.0";
> +  version = "0.34.0";
>    format = "setuptools";

```suggestion
  pyproject = true;
```
Could you replace this deprecated parameter to avoid a legacy build?
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-parameters-buildpythonpackage-parameters
