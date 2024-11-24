From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.pyftdi: 0.55.4 -> 0.56.0
Date: Sun, 24 Nov 2024 13:42:32 +0000
Message-ID: <358637.rc1855453692@nixpkgs.nixlore.dev>
In-Reply-To: <358637.patch.23ed5b9d5538@nixpkgs.nixlore.dev>
References: <358637@nixpkgs.nixlore.dev> <358637.patch.23ed5b9d5538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358637#discussion_r1855453692
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyftdi/default.nix b/pkgs/development/python-modules/pyftdi/default.nix
> @@ -10,7 +10,7 @@
>  
>  buildPythonPackage rec {
>    pname = "pyftdi";
> -  version = "0.55.4";
> +  version = "0.56.0";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.9";
```
