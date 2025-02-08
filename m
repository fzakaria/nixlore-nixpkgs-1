From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.aiosqlite: 0.20.0 -> 0.21.0
Date: Sat, 08 Feb 2025 14:31:52 +0000
Message-ID: <380339.rc1947836139@nixpkgs.nixlore.dev>
In-Reply-To: <380339.patch.01e7df72b15a@nixpkgs.nixlore.dev>
References: <380339@nixpkgs.nixlore.dev> <380339.patch.01e7df72b15a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380339#discussion_r1947836139
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiosqlite/default.nix b/pkgs/development/python-modules/aiosqlite/default.nix
> @@ -10,7 +10,7 @@
>  
>  buildPythonPackage rec {
>    pname = "aiosqlite";
> -  version = "0.20.0";
> +  version = "0.21.0";
>    format = "pyproject";
>  
>    disabled = pythonOlder "3.8";

```suggestion
  disabled = pythonOlder "3.9";
```
