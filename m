From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] angr-management: init at 9.2.130
Date: Mon, 09 Dec 2024 12:32:32 +0000
Message-ID: <360310.rc1875905135@nixpkgs.nixlore.dev>
In-Reply-To: <360310@nixpkgs.nixlore.dev>
References: <360310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360310#discussion_r1875905135
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyside6-qtads/find-nix-deps.patch b/pkgs/development/python-modules/pyside6-qtads/find-nix-deps.patch
> @@ -0,0 +1,58 @@
> [...]
> +     "setuptools>=45",
> +     "setuptools_scm[toml]>=6.0",
> +     "cmake_build_extension",
> +-    "PySide6-Essentials",
> ++    "PySide6",
> +     "shiboken6",
> +-    "shiboken6_generator"
> ++    # "shiboken6_generator"

```suggestion
```
