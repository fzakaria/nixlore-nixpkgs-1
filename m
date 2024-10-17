From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lenovo-legion: 0.0.12 -> 0.0.18 with patches in master
Date: Thu, 17 Oct 2024 11:32:08 +0000
Message-ID: <348417.rc1804600113@nixpkgs.nixlore.dev>
In-Reply-To: <348417.rc1804586849@nixpkgs.nixlore.dev>
References: <348417@nixpkgs.nixlore.dev> <348417.rc1804586849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348417#discussion_r1804600113
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/lenovo-legion/app.nix b/pkgs/os-specific/linux/lenovo-legion/app.nix
> @@ -1,37 +1,45 @@
> [...]
> +  wrapQtAppsHook,
> +  python3,
> +}:
>  
>  python3.pkgs.buildPythonApplication rec {
>    pname = "lenovo-legion-app";
> -  version = "0.0.12";
> +  version = "0.0.18";

Nevermind, this apparently isn't working...

```
  File "/nix/store/l7idy2qiiv0v0b6khfjvz3l5k6mnm47l-python3.12-setuptools-72.1.0/lib/python3.12/site-packages/setuptools/_vendor/packaging/version.py", line 202, in __init__
    raise InvalidVersion(f"Invalid version: '{version}'")
packaging.version.InvalidVersion: Invalid version: '0.0.18-unstable-2024-09-22'
```
