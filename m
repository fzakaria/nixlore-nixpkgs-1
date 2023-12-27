From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.skodaconnect: 1.3.8 -> 1.3.9
Date: Wed, 27 Dec 2023 16:01:34 +0000
Message-ID: <277110.rc1437126612@nixpkgs.nixlore.dev>
In-Reply-To: <277110.patch.c6aef2e8b794@nixpkgs.nixlore.dev>
References: <277110@nixpkgs.nixlore.dev> <277110.patch.c6aef2e8b794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277110#discussion_r1437126612
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/skodaconnect/default.nix b/pkgs/development/python-modules/skodaconnect/default.nix
> @@ -12,7 +12,7 @@
>  
>  buildPythonPackage rec {
>    pname = "skodaconnect";
> -  version = "1.3.8";
> +  version = "1.3.9";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.8";

```suggestion
  disabled = pythonOlder "3.11";
```
