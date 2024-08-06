From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/43] [python-updates] Various updates, setuptools stabilization
Date: Tue, 06 Aug 2024 11:59:20 +0000
Message-ID: <332685.rc1705411122@nixpkgs.nixlore.dev>
In-Reply-To: <332685.patch.ccd56ee7c3c9@nixpkgs.nixlore.dev>
References: <332685@nixpkgs.nixlore.dev> <332685.patch.ccd56ee7c3c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332685#discussion_r1705411122
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pdm-backend/default.nix b/pkgs/development/python-modules/pdm-backend/default.nix
> @@ -17,14 +17,14 @@
>  
>  buildPythonPackage rec {
>    pname = "pdm-backend";
> -  version = "2.3.1";
> +  version = "2.3.3";
>    format = "pyproject";

```suggestion
  pyproject = true;
```
