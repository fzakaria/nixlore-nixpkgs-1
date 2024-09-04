From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] slither-analyzer: 0.10.3 -> 0.10.4 | python312Packages.web3: 6.5.0 -> 6.20.3 | python312Packages.pyunormalize: init at 15.1.0 | python312Packages.prettytable: 3.10.1 -> 3.10.2
Date: Wed, 04 Sep 2024 08:48:22 +0000
Message-ID: <337542.rc1743328109@nixpkgs.nixlore.dev>
In-Reply-To: <337542.rc1742678077@nixpkgs.nixlore.dev>
References: <337542@nixpkgs.nixlore.dev> <337542.rc1742678077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337542#discussion_r1743328109
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/web3/default.nix b/pkgs/development/python-modules/web3/default.nix
> @@ -16,11 +16,12 @@
> [...]
> +  pyunormalize,
>  }:
>  
>  buildPythonPackage rec {
>    pname = "web3";
> -  version = "6.5.0";
> +  version = "6.20.3";
>    format = "setuptools";

By doing so, these errors popped up:
```
       >   - ckzg not installed
       >   - hexbytes<0.4.0,>=0.1.0 not satisfied by version 1.2.0
       >   - lru-dict<1.3.0,>=1.1.6 not satisfied by version 1.3.0
```
