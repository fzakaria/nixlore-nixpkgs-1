From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.bandit: 1.7.5 -> 1.7.6
Date: Sat, 09 Dec 2023 22:58:24 +0000
Message-ID: <273208.rc1421606033@nixpkgs.nixlore.dev>
In-Reply-To: <273208.patch.f4f43e5f52ae@nixpkgs.nixlore.dev>
References: <273208@nixpkgs.nixlore.dev> <273208.patch.f4f43e5f52ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273208#discussion_r1421606033
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bandit/default.nix b/pkgs/development/python-modules/bandit/default.nix
> @@ -12,14 +12,14 @@
>  
>  buildPythonPackage rec {
>    pname = "bandit";
> -  version = "1.7.5";
> +  version = "1.7.6";
>    format = "setuptools";
>  
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.8";
```
