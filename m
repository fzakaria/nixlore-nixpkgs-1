From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.stdlibs: 2022.10.9 -> 2023.11.2
Date: Sat, 04 Nov 2023 02:28:09 +0000
Message-ID: <265325.rc1382319601@nixpkgs.nixlore.dev>
In-Reply-To: <265325.patch.87c1b963b54b@nixpkgs.nixlore.dev>
References: <265325@nixpkgs.nixlore.dev> <265325.patch.87c1b963b54b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265325#discussion_r1382319601
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stdlibs/default.nix b/pkgs/development/python-modules/stdlibs/default.nix
> @@ -7,7 +7,7 @@
>  
>  buildPythonPackage rec {
>    pname = "stdlibs";
> -  version = "2022.10.9";
> +  version = "2023.11.2";
>    format = "pyproject";
>  
>    disabled = pythonOlder "3.7";

https://github.com/omnilib/stdlibs/blob/a2f0bbf6198589218abe8d38878acafc2e89af21/pyproject.toml#L20
```suggestion
  disabled = pythonOlder "3.8";
```
