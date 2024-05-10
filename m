From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.tidalapi: fix build error; python3Packages.mpegdash: init at 0.4.0
Date: Fri, 10 May 2024 00:38:08 +0000
Message-ID: <310439.rc1596127657@nixpkgs.nixlore.dev>
In-Reply-To: <310439.patch.24dcde46bfbb@nixpkgs.nixlore.dev>
References: <310439@nixpkgs.nixlore.dev> <310439.patch.24dcde46bfbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310439#discussion_r1596127657
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mpegdash/default.nix b/pkgs/development/python-modules/mpegdash/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  lib,
> +  buildPythonPackage,
> +  fetchFromGitHub,
> +  unittestCheckHook,
> +}:
> +buildPythonPackage rec {
> +  pname = "mpegdash";
> +  version = "0.4.0";

```suggestion
  version = "0.4.0";
  pyproject = true;
```
