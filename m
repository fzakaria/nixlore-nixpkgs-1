From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.dbus-fast: 2.22.1 -> 2.23.0
Date: Sun, 01 Sep 2024 04:32:55 +0000
Message-ID: <336502.rc1739971632@nixpkgs.nixlore.dev>
In-Reply-To: <336502.patch.9fe5a470fa78@nixpkgs.nixlore.dev>
References: <336502@nixpkgs.nixlore.dev> <336502.patch.9fe5a470fa78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336502#discussion_r1739971632
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dbus-fast/default.nix b/pkgs/development/python-modules/dbus-fast/default.nix
> @@ -14,7 +14,7 @@
>  
>  buildPythonPackage rec {
>    pname = "dbus-fast";
> -  version = "2.22.1";
> +  version = "2.23.0";

```suggestion
  version = "2.24.0";
```
