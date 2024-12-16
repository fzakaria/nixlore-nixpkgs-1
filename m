From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.python-box: 7.2.0 -> 7.3.0
Date: Mon, 16 Dec 2024 14:46:40 +0000
Message-ID: <365431.rc1886944934@nixpkgs.nixlore.dev>
In-Reply-To: <365431.patch.623299a79b04@nixpkgs.nixlore.dev>
References: <365431@nixpkgs.nixlore.dev> <365431.patch.623299a79b04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365431#discussion_r1886944934
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-box/default.nix b/pkgs/development/python-modules/python-box/default.nix
> @@ -16,16 +16,16 @@
>  
>  buildPythonPackage rec {
>    pname = "python-box";
> -  version = "7.2.0";
> +  version = "7.3.0";
>    format = "setuptools";
>  
>    disabled = pythonOlder "3.8";

```suggestion
  disabled = pythonOlder "3.9";
```
