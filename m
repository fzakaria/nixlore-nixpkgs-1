From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/43] [python-updates] Various updates, setuptools stabilization
Date: Tue, 06 Aug 2024 11:57:44 +0000
Message-ID: <332685.rc1705409140@nixpkgs.nixlore.dev>
In-Reply-To: <332685.patch.9d4242c75994@nixpkgs.nixlore.dev>
References: <332685@nixpkgs.nixlore.dev> <332685.patch.9d4242c75994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332685#discussion_r1705409140
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sqlalchemy/default.nix b/pkgs/development/python-modules/sqlalchemy/default.nix
> @@ -41,7 +41,7 @@
>  
>  buildPythonPackage rec {
>    pname = "sqlalchemy";
> -  version = "2.0.31";
> +  version = "2.0.32";
>    format = "pyproject";

```suggestion
  pyproject = true;
```
