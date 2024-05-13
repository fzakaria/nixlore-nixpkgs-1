From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.xmldiff: refactor
Date: Mon, 13 May 2024 12:43:57 +0000
Message-ID: <310097.rc1598415490@nixpkgs.nixlore.dev>
In-Reply-To: <310097.patch.bd34831f5abb@nixpkgs.nixlore.dev>
References: <310097@nixpkgs.nixlore.dev> <310097.patch.bd34831f5abb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310097#discussion_r1598415490
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xmldiff/default.nix b/pkgs/development/python-modules/xmldiff/default.nix
> @@ -10,7 +10,7 @@
>  buildPythonPackage rec {
>    pname = "xmldiff";
>    version = "2.6.3";
> -  format = "setuptools";
> +  pyformat = true;

```suggestion
  pyproject = true;
```
