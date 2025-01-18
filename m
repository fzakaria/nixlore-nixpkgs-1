From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.ibm-cloud-sdk-core: 3.22.0 -> 3.22.1
Date: Sat, 18 Jan 2025 15:11:23 +0000
Message-ID: <374737.rc1921089548@nixpkgs.nixlore.dev>
In-Reply-To: <374737.patch.50a0cef71913@nixpkgs.nixlore.dev>
References: <374737@nixpkgs.nixlore.dev> <374737.patch.50a0cef71913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374737#discussion_r1921089548
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ibm-cloud-sdk-core/default.nix b/pkgs/development/python-modules/ibm-cloud-sdk-core/default.nix
> @@ -14,7 +14,7 @@
>  
>  buildPythonPackage rec {
>    pname = "ibm-cloud-sdk-core";
> -  version = "3.22.0";
> +  version = "3.22.1";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.8";

```suggestion
  disabled = pythonOlder "3.9";
```
