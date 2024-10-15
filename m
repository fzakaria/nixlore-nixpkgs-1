From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.sense-energy: 0.12.4 -> 0.13.2
Date: Tue, 15 Oct 2024 21:35:09 +0000
Message-ID: <348745.rc1802046144@nixpkgs.nixlore.dev>
In-Reply-To: <348745.patch.0fd65983d901@nixpkgs.nixlore.dev>
References: <348745@nixpkgs.nixlore.dev> <348745.patch.0fd65983d901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348745#discussion_r1802046144
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sense-energy/default.nix b/pkgs/development/python-modules/sense-energy/default.nix
> @@ -16,7 +16,7 @@
>  
>  buildPythonPackage rec {
>    pname = "sense-energy";
> -  version = "0.12.4";
> +  version = "0.13.2";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.9";
```
