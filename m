From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.zigpy-deconz: 0.24.1 -> 0.24.2
Date: Tue, 06 May 2025 16:18:33 +0000
Message-ID: <403513.rc2075826630@nixpkgs.nixlore.dev>
In-Reply-To: <403513.patch.0e6b798f377f@nixpkgs.nixlore.dev>
References: <403513@nixpkgs.nixlore.dev> <403513.patch.0e6b798f377f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403513#discussion_r2075826630
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zigpy-deconz/default.nix b/pkgs/development/python-modules/zigpy-deconz/default.nix
> @@ -13,7 +13,7 @@
>  
>  buildPythonPackage rec {
>    pname = "zigpy-deconz";
> -  version = "0.24.1";
> +  version = "0.24.2";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.8";
```
