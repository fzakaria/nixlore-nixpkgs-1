From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.autopep8: 2.3.1 -> 2.3.2
Date: Sat, 18 Jan 2025 14:54:48 +0000
Message-ID: <374720.rc1921086197@nixpkgs.nixlore.dev>
In-Reply-To: <374720.patch.6000d0710994@nixpkgs.nixlore.dev>
References: <374720@nixpkgs.nixlore.dev> <374720.patch.6000d0710994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374720#discussion_r1921086197
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/autopep8/default.nix b/pkgs/development/python-modules/autopep8/default.nix
> @@ -12,7 +12,7 @@
>  
>  buildPythonPackage rec {
>    pname = "autopep8";
> -  version = "2.3.1";
> +  version = "2.3.2";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.9";
```
