From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.stanza: 1.6.1 -> 1.7.0
Date: Wed, 03 Jan 2024 20:08:58 +0000
Message-ID: <276079.rc1440892249@nixpkgs.nixlore.dev>
In-Reply-To: <276079.patch.422703d79845@nixpkgs.nixlore.dev>
References: <276079@nixpkgs.nixlore.dev> <276079.patch.422703d79845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276079#discussion_r1440892249
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stanza/default.nix b/pkgs/development/python-modules/stanza/default.nix
> @@ -14,7 +14,7 @@
>  
>  buildPythonPackage rec {
>    pname = "stanza";
> -  version = "1.6.1";
> +  version = "1.7.0";
>    format = "setuptools";
>  
>    disabled = pythonOlder "3.6";

```suggestion
  disabled = pythonOlder "3.8";
```
