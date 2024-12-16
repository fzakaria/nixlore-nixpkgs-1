From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.diff-cover: 9.2.0 -> 9.2.1
Date: Mon, 16 Dec 2024 15:03:39 +0000
Message-ID: <365543.rc1886975336@nixpkgs.nixlore.dev>
In-Reply-To: <365543.patch.f0579eba7ff3@nixpkgs.nixlore.dev>
References: <365543@nixpkgs.nixlore.dev> <365543.patch.f0579eba7ff3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365543#discussion_r1886975336
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/diff-cover/default.nix b/pkgs/development/python-modules/diff-cover/default.nix
> @@ -20,15 +20,15 @@
>  
>  buildPythonPackage rec {
>    pname = "diff-cover";
> -  version = "9.2.0";
> +  version = "9.2.1";
>    format = "pyproject";
>  
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.9";
```
