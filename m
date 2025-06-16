From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.sv-ttk: 2.6.0 -> 2.6.1
Date: Mon, 16 Jun 2025 20:53:39 +0000
Message-ID: <417021.rc2150864496@nixpkgs.nixlore.dev>
In-Reply-To: <417021.patch.172acfc47b7e@nixpkgs.nixlore.dev>
References: <417021@nixpkgs.nixlore.dev> <417021.patch.172acfc47b7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417021#discussion_r2150864496
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sv-ttk/default.nix b/pkgs/development/python-modules/sv-ttk/default.nix
> @@ -8,15 +8,15 @@
>  
>  buildPythonPackage rec {
>    pname = "sv-ttk";
> -  version = "2.6.0";
> +  version = "2.6.1";
>    format = "setuptools";
>  
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.9";
```
