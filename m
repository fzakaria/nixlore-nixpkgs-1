From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/43] [python-updates] Various updates, setuptools stabilization
Date: Tue, 06 Aug 2024 11:59:10 +0000
Message-ID: <332685.rc1705410926@nixpkgs.nixlore.dev>
In-Reply-To: <332685.patch.26414d70afde@nixpkgs.nixlore.dev>
References: <332685@nixpkgs.nixlore.dev> <332685.patch.26414d70afde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332685#discussion_r1705410926
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pillow/default.nix b/pkgs/development/python-modules/pillow/default.nix
> @@ -35,15 +35,15 @@
>  import ./generic.nix (
>    rec {
>      pname = "pillow";
> -    version = "10.3.0";
> +    version = "10.4.0";
>      format = "pyproject";

```suggestion
    pyproject = true;
```
