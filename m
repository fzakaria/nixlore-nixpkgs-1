From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_python3Packages.pynput:_1.7.6_=E2=86=92_1.7.7?=
Date: Sun, 17 Nov 2024 15:58:46 +0000
Message-ID: <324879.rc1845501626@nixpkgs.nixlore.dev>
In-Reply-To: <324879.patch.0b7ca90aa9f8@nixpkgs.nixlore.dev>
References: <324879@nixpkgs.nixlore.dev> <324879.patch.0b7ca90aa9f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324879#discussion_r1845501626
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pynput/default.nix b/pkgs/development/python-modules/pynput/default.nix
> @@ -21,19 +22,23 @@
>  
>  buildPythonPackage rec {
>    pname = "pynput";
> -  version = "1.7.6";
> +  version = "1.7.7";
>    format = "pyproject";

```suggestion
  pyproject = true;
```
