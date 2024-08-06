From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python312Packages.aioairzone-cloud: 0.5.5 -> 0.6.1
Date: Tue, 06 Aug 2024 18:05:10 +0000
Message-ID: <332443.rc1705928401@nixpkgs.nixlore.dev>
In-Reply-To: <332443@nixpkgs.nixlore.dev>
References: <332443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332443#discussion_r1705928401
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aioairzone-cloud/default.nix b/pkgs/development/python-modules/aioairzone-cloud/default.nix
> @@ -9,7 +9,7 @@
>  
>  buildPythonPackage rec {
>    pname = "aioairzone-cloud";
> -  version = "0.5.5";
> +  version = "0.6.1";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.11";
```
