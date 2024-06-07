From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.notify-py: 0.3.42 -> 0.3.43
Date: Fri, 07 Jun 2024 02:59:11 +0000
Message-ID: <317882.rc1630570635@nixpkgs.nixlore.dev>
In-Reply-To: <317882.patch.205302af9015@nixpkgs.nixlore.dev>
References: <317882@nixpkgs.nixlore.dev> <317882.patch.205302af9015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317882#discussion_r1630570635
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/notify-py/default.nix b/pkgs/development/python-modules/notify-py/default.nix
> @@ -19,7 +19,7 @@
>  
>  buildPythonPackage rec {
>    pname = "notify-py";
> -  version = "0.3.42";
> +  version = "0.3.43";
>    format = "pyproject";

```suggestion
  pyproject = true;
```
