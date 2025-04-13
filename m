From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pytest-repeat: 0.9.3 -> 0.9.4
Date: Sun, 13 Apr 2025 13:53:06 +0000
Message-ID: <398028.rc2041130307@nixpkgs.nixlore.dev>
In-Reply-To: <398028.patch.8682bb4c83c7@nixpkgs.nixlore.dev>
References: <398028@nixpkgs.nixlore.dev> <398028.patch.8682bb4c83c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398028#discussion_r2041130307
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-repeat/default.nix b/pkgs/development/python-modules/pytest-repeat/default.nix
> @@ -11,15 +11,15 @@
>  
>  buildPythonPackage rec {
>    pname = "pytest-repeat";
> -  version = "0.9.3";
> +  version = "0.9.4";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.9";
```
