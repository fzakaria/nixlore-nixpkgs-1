From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.a2wsgi: 1.10.0 -> 1.10.2
Date: Tue, 20 Feb 2024 21:09:25 +0000
Message-ID: <290255.rc1496512312@nixpkgs.nixlore.dev>
In-Reply-To: <290255.patch.53baae6a3994@nixpkgs.nixlore.dev>
References: <290255@nixpkgs.nixlore.dev> <290255.patch.53baae6a3994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290255#discussion_r1496512312
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/a2wsgi/default.nix b/pkgs/development/python-modules/a2wsgi/default.nix
> @@ -10,12 +10,12 @@
>  
>  buildPythonPackage rec {
>    pname = "a2wsgi";
> -  version = "1.10.0";
> +  version = "1.10.2";
>    format = "pyproject";

```suggestion
  pyproject = true;
```
