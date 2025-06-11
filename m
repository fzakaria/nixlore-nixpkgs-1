From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gidgethub: 5.3.0 -> 5.4.0
Date: Wed, 11 Jun 2025 17:48:30 +0000
Message-ID: <415636.rc2140756170@nixpkgs.nixlore.dev>
In-Reply-To: <415636.patch.21c2dbe5c52d@nixpkgs.nixlore.dev>
References: <415636@nixpkgs.nixlore.dev> <415636.patch.21c2dbe5c52d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415636#discussion_r2140756170
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gidgethub/default.nix b/pkgs/development/python-modules/gidgethub/default.nix
> @@ -16,14 +16,14 @@
>  
>  buildPythonPackage rec {
>    pname = "gidgethub";
> -  version = "5.3.0";
> +  version = "5.4.0";
>    format = "pyproject";
>  
>    disabled = pythonOlder "3.6";

```suggestion
  disabled = pythonOlder "3.8";
```
