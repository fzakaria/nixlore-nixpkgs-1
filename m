From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.responses: 0.23.3 -> 0.24.0
Date: Sat, 04 Nov 2023 02:39:48 +0000
Message-ID: <265338.rc1382321229@nixpkgs.nixlore.dev>
In-Reply-To: <265338.patch.6eed048cc5fb@nixpkgs.nixlore.dev>
References: <265338@nixpkgs.nixlore.dev> <265338.patch.6eed048cc5fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265338#discussion_r1382321229
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/responses/default.nix b/pkgs/development/python-modules/responses/default.nix
> @@ -17,7 +17,7 @@
>  
>  buildPythonPackage rec {
>    pname = "responses";
> -  version = "0.23.3";
> +  version = "0.24.0";
>    format = "setuptools";
>  
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.8";
```
https://github.com/getsentry/responses/blob/5579f8ecbe4bc59e04bc334f98c8a68b93c57cb3/setup.py#L79
