From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.aiokafka: 0.10.0 -> 0.11.0
Date: Fri, 19 Jul 2024 07:15:19 +0000
Message-ID: <328348.rc1683926474@nixpkgs.nixlore.dev>
In-Reply-To: <328348.patch.45c1cd7888f2@nixpkgs.nixlore.dev>
References: <328348@nixpkgs.nixlore.dev> <328348.patch.45c1cd7888f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328348#discussion_r1683926474
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiokafka/default.nix b/pkgs/development/python-modules/aiokafka/default.nix
> @@ -17,7 +17,7 @@
>  
>  buildPythonPackage rec {
>    pname = "aiokafka";
> -  version = "0.10.0";
> +  version = "0.11.0";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.8";
```
