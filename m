From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.rtree: 1.3.0 -> 1.4.0
Date: Tue, 11 Mar 2025 19:21:57 +0000
Message-ID: <388949.rc1989986864@nixpkgs.nixlore.dev>
In-Reply-To: <388949.patch.bc7a33189ed8@nixpkgs.nixlore.dev>
References: <388949@nixpkgs.nixlore.dev> <388949.patch.bc7a33189ed8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388949#discussion_r1989986864
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rtree/default.nix b/pkgs/development/python-modules/rtree/default.nix
> @@ -13,7 +13,7 @@
>  
>  buildPythonPackage rec {
>    pname = "rtree";
> -  version = "1.3.0";
> +  version = "1.4.0";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.8";

```suggestion
  disabled = pythonOlder "3.9";
```
