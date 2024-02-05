From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.litellm: use pyproject = true
Date: Mon, 05 Feb 2024 21:31:14 +0000
Message-ID: <286565.rc1478930353@nixpkgs.nixlore.dev>
In-Reply-To: <286565.patch.f63ae38014c9@nixpkgs.nixlore.dev>
References: <286565@nixpkgs.nixlore.dev> <286565.patch.f63ae38014c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286565#discussion_r1478930353
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/litellm/default.nix b/pkgs/development/python-modules/litellm/default.nix
> @@ -12,15 +12,14 @@
> [...]
>  , appdirs
>  , aiohttp
> -, httpx
>  }:
>  let
>    version = "1.22.3";
>  in
>  buildPythonPackage rec {

```suggestion
buildPythonPackage {
```
or inline `version`.
