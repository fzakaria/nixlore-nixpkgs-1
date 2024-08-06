From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.bokeh: 3.5.0 -> 3.5.2
Date: Tue, 06 Aug 2024 17:58:57 +0000
Message-ID: <332613.rc1705921939@nixpkgs.nixlore.dev>
In-Reply-To: <332613.patch.9a8f14b55355@nixpkgs.nixlore.dev>
References: <332613@nixpkgs.nixlore.dev> <332613.patch.9a8f14b55355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332613#discussion_r1705921939
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bokeh/default.nix b/pkgs/development/python-modules/bokeh/default.nix
> @@ -47,14 +47,14 @@
>  buildPythonPackage rec {
>    pname = "bokeh";
>    # update together with panel which is not straightforward
> -  version = "3.5.0";
> +  version = "3.5.1";
>    format = "pyproject";

```suggestion
  pyproject = true;
```
