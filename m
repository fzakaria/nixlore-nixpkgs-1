From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.asyncua: 1.1.0 -> 1.1.5
Date: Fri, 19 Jul 2024 16:34:32 +0000
Message-ID: <328157.rc1684621085@nixpkgs.nixlore.dev>
In-Reply-To: <328157.patch.ddb24b2a0c18@nixpkgs.nixlore.dev>
References: <328157@nixpkgs.nixlore.dev> <328157.patch.ddb24b2a0c18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328157#discussion_r1684621085
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/asyncua/default.nix b/pkgs/development/python-modules/asyncua/default.nix
> @@ -20,7 +20,7 @@
>  
>  buildPythonPackage rec {
>    pname = "asyncua";
> -  version = "1.1.0";
> +  version = "1.1.5";
>    pyproject = true;

```suggestion
  pyproject = true;
  disabled = pythonAtLeast "3.12";
```
