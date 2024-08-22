From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.scales: run tests using pytestCheckHook
Date: Thu, 22 Aug 2024 14:28:40 +0000
Message-ID: <334466.rc1727170101@nixpkgs.nixlore.dev>
In-Reply-To: <334466.patch.9c099290d159@nixpkgs.nixlore.dev>
References: <334466@nixpkgs.nixlore.dev> <334466.patch.9c099290d159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334466#discussion_r1727170101
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scales/default.nix b/pkgs/development/python-modules/scales/default.nix
> @@ -16,11 +17,23 @@ buildPythonPackage rec {
>      sha256 = "8b6930f7d4bf115192290b44c757af5e254e3fcfcb75ff9a51f5c96a404e2753";
>    };
>  
> -  nativeCheckInputs = [ nose ];
> +  patches = [
> +    # Use html module in Python 3 and cgi module in Python 2

```suggestion
    # Use html module in Python 3 and cgi module in Python 2
    # https://github.com/Cue/scales/pull/47
```
