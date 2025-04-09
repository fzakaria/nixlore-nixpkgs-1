From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.deltalake: 0.20.1 -> 0.25.5
Date: Wed, 09 Apr 2025 00:45:48 +0000
Message-ID: <395174.rc2034228168@nixpkgs.nixlore.dev>
In-Reply-To: <395174.patch.89d00af6f745@nixpkgs.nixlore.dev>
References: <395174@nixpkgs.nixlore.dev> <395174.patch.89d00af6f745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395174#discussion_r2034228168
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deltalake/default.nix b/pkgs/development/python-modules/deltalake/default.nix
> @@ -15,22 +15,23 @@
> [...]
>    azure-storage-blob,
>  }:
>  
>  buildPythonPackage rec {
>    pname = "deltalake";
> -  version = "0.20.1";
> +  version = "0.25.5";
>    format = "pyproject";

```suggestion
  pyproject = true;
```
