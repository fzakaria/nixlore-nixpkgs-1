From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python312Packages: aiohttp: 3.11.2 -> 3.11.9, yarl 1.17.3 -> 1.18.3, cryptography 43.0.1 -> 44.0.0, pyopenssl 24.2.1 -> 24.3.0
Date: Wed, 04 Dec 2024 02:23:04 +0000
Message-ID: <361548.rc1868627369@nixpkgs.nixlore.dev>
In-Reply-To: <361548.patch.534b9a983f43@nixpkgs.nixlore.dev>
References: <361548@nixpkgs.nixlore.dev> <361548.patch.534b9a983f43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361548#discussion_r1868627369
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yarl/default.nix b/pkgs/development/python-modules/yarl/default.nix
> @@ -18,7 +18,7 @@
>  
>  buildPythonPackage rec {
>    pname = "yarl";
> -  version = "1.17.1";
> +  version = "1.18.3";
>  
>    disabled = pythonOlder "3.8";

```suggestion
  disabled = pythonOlder "3.9";
```
