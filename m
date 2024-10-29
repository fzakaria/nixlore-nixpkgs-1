From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swaytools: 0.1.1 -> 0.1.2
Date: Tue, 29 Oct 2024 10:00:12 +0000
Message-ID: <350643.rc1820478229@nixpkgs.nixlore.dev>
In-Reply-To: <350643.patch.9b175cffd7ad@nixpkgs.nixlore.dev>
References: <350643@nixpkgs.nixlore.dev> <350643.patch.9b175cffd7ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350643#discussion_r1820478229
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/swaytools/default.nix b/pkgs/tools/wayland/swaytools/default.nix
> @@ -1,16 +1,20 @@
> [...]
> +{ lib, setuptools, buildPythonApplication, fetchFromGitHub, slurp }:
>  
>  buildPythonApplication rec {
>    pname = "swaytools";
> -  version = "0.1.1";
> +  version = "0.1.2";
> +
> +  format = "pyproject";

```suggestion
  pyproject = true;
```
