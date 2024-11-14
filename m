From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.identify: 2.6.1 -> 2.6.2
Date: Thu, 14 Nov 2024 13:53:49 +0000
Message-ID: <355873.rc1842260759@nixpkgs.nixlore.dev>
In-Reply-To: <355873.patch.b5d0e590f606@nixpkgs.nixlore.dev>
References: <355873@nixpkgs.nixlore.dev> <355873.patch.b5d0e590f606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355873#discussion_r1842260759
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/identify/default.nix b/pkgs/development/python-modules/identify/default.nix
> @@ -11,7 +11,7 @@
>  
>  buildPythonPackage rec {
>    pname = "identify";
> -  version = "2.6.1";
> +  version = "2.6.2";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.8";

```suggestion
  disabled = pythonOlder "3.9";
```
