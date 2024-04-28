From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epy: init at 2023.6.11
Date: Sun, 28 Apr 2024 20:53:45 +0000
Message-ID: <291516.rc1582378977@nixpkgs.nixlore.dev>
In-Reply-To: <291516.patch.52e7c4d8d0d6@nixpkgs.nixlore.dev>
References: <291516@nixpkgs.nixlore.dev> <291516.patch.52e7c4d8d0d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291516#discussion_r1582378977
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ep/epy/package.nix b/pkgs/by-name/ep/epy/package.nix
> @@ -0,0 +1,23 @@
> +{ lib, python3Packages, fetchPypi }:
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "epy";
> +  version = "2023.6.11";

```suggestion
  version = "2023.6.11";
  pyproject = true;
```

this likely also requires `python3Packages.setuptools` in nativeBuildInputs
