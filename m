From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.aiodiscover: 2.2.0 -> 2.6.1
Date: Sun, 02 Mar 2025 20:08:00 +0000
Message-ID: <379925.rc1976705352@nixpkgs.nixlore.dev>
In-Reply-To: <379925.patch.4238ff180497@nixpkgs.nixlore.dev>
References: <379925@nixpkgs.nixlore.dev> <379925.patch.4238ff180497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379925#discussion_r1976705352
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiodiscover/default.nix b/pkgs/development/python-modules/aiodiscover/default.nix
> @@ -18,7 +18,7 @@
>  
>  buildPythonPackage rec {
>    pname = "aiodiscover";
> -  version = "2.2.0";
> +  version = "2.6.1";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.9";
```
or remove
