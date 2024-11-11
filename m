From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.rq: 1.16.2 -> 2.1
Date: Mon, 11 Nov 2024 13:30:09 +0000
Message-ID: <351985.rc1836679876@nixpkgs.nixlore.dev>
In-Reply-To: <351985.patch.ff3c8cda0450@nixpkgs.nixlore.dev>
References: <351985@nixpkgs.nixlore.dev> <351985.patch.ff3c8cda0450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351985#discussion_r1836679876
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rq/default.nix b/pkgs/development/python-modules/rq/default.nix
> @@ -20,7 +20,7 @@
>  
>  buildPythonPackage rec {
>    pname = "rq";
> -  version = "1.16.2";
> +  version = "2.0";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.8";
```
