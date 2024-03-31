From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.jaraco-abode: 5.1.0 -> 5.1.1
Date: Sun, 31 Mar 2024 04:48:20 +0000
Message-ID: <298519.rc1545542656@nixpkgs.nixlore.dev>
In-Reply-To: <298519.patch.83c5b107971a@nixpkgs.nixlore.dev>
References: <298519@nixpkgs.nixlore.dev> <298519.patch.83c5b107971a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298519#discussion_r1545542656
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaraco-abode/default.nix b/pkgs/development/python-modules/jaraco-abode/default.nix
> @@ -24,16 +24,16 @@
> [...]
>  buildPythonPackage rec {
>    pname = "jaraco-abode";
> -  version = "5.1.0";
> -  format = "pyproject";
> +  version = "5.1.1";
> +  pyproject = true;
>  
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.8";
```
