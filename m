From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dasbus: unstable-11-10-2022 -> 0-unstable-2023-07-10
Date: Mon, 22 Jul 2024 15:33:49 +0000
Message-ID: <328953.rc1686751215@nixpkgs.nixlore.dev>
In-Reply-To: <328953.patch.6dd77ec3dd04@nixpkgs.nixlore.dev>
References: <328953@nixpkgs.nixlore.dev> <328953.patch.6dd77ec3dd04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328953#discussion_r1686751215
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dasbus/default.nix b/pkgs/development/python-modules/dasbus/default.nix
> @@ -6,27 +6,33 @@
> [...]
> +  unstableGitUpdater,
>  }:
>  
>  buildPythonPackage rec {
>    pname = "dasbus";
> -  version = "unstable-11-10-2022";
> +  version = "0-unstable-2023-07-10";
>    format = "pyproject";

```suggestion
  pyproject = true;
```
