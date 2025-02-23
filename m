From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.brother: 4.3.1 -> 5.0.0
Date: Sun, 23 Feb 2025 04:02:39 +0000
Message-ID: <382583.rc1966664777@nixpkgs.nixlore.dev>
In-Reply-To: <382583.patch.25b84e5b0bcd@nixpkgs.nixlore.dev>
References: <382583@nixpkgs.nixlore.dev> <382583.patch.25b84e5b0bcd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382583#discussion_r1966664777
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/brother/default.nix b/pkgs/development/python-modules/brother/default.nix
> @@ -15,7 +15,7 @@
>  
>  buildPythonPackage rec {
>    pname = "brother";
> -  version = "4.3.1";
> +  version = "5.0.0";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.11";

```suggestion
  disabled = pythonOlder "3.12";
```
