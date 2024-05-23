From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.pydeconz: 115 -> 116
Date: Thu, 23 May 2024 01:15:45 +0000
Message-ID: <313806.rc1610837524@nixpkgs.nixlore.dev>
In-Reply-To: <313806.patch.bf8a1a8c4e02@nixpkgs.nixlore.dev>
References: <313806@nixpkgs.nixlore.dev> <313806.patch.bf8a1a8c4e02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313806#discussion_r1610837524
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydeconz/default.nix b/pkgs/development/python-modules/pydeconz/default.nix
> @@ -14,7 +14,7 @@
>  
>  buildPythonPackage rec {
>    pname = "pydeconz";
> -  version = "115";
> +  version = "116";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.11";

```suggestion
  disabled = pythonOlder "3.12";
```
