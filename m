From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.rope: 1.9.0 -> 1.12.0
Date: Fri, 08 Mar 2024 14:53:26 +0000
Message-ID: <282897.rc1517820955@nixpkgs.nixlore.dev>
In-Reply-To: <282897.patch.7bb7fc9ab70d@nixpkgs.nixlore.dev>
References: <282897@nixpkgs.nixlore.dev> <282897.patch.7bb7fc9ab70d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282897#discussion_r1517820955
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rope/default.nix b/pkgs/development/python-modules/rope/default.nix
> @@ -10,7 +10,7 @@
>  
>  buildPythonPackage rec {
>    pname = "rope";
> -  version = "1.9.0";
> +  version = "1.12.0";
>    format = "pyproject";
>  
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.8";
```
