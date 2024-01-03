From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.xml2rfc: 3.18.2 -> 3.19.0
Date: Wed, 03 Jan 2024 19:21:12 +0000
Message-ID: <276179.rc1440842102@nixpkgs.nixlore.dev>
In-Reply-To: <276179.patch.867d17f20463@nixpkgs.nixlore.dev>
References: <276179@nixpkgs.nixlore.dev> <276179.patch.867d17f20463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276179#discussion_r1440842102
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xml2rfc/default.nix b/pkgs/development/python-modules/xml2rfc/default.nix
> @@ -27,7 +27,7 @@
>  
>  buildPythonPackage rec {
>    pname = "xml2rfc";
> -  version = "3.18.2";
> +  version = "3.19.0";
>    format = "setuptools";
>  
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.8";
```
