From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyfa: init at 2.60.1
Date: Tue, 15 Oct 2024 21:17:02 +0000
Message-ID: <314934.rc1802030599@nixpkgs.nixlore.dev>
In-Reply-To: <314934.rc1801843658@nixpkgs.nixlore.dev>
References: <314934@nixpkgs.nixlore.dev> <314934.rc1801843658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314934#discussion_r1802030599
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pyfa/package.nix b/pkgs/by-name/py/pyfa/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  lib,
> +  appimageTools,
> +  fetchurl,
> +}:
> +let
> +  version = "2.60.1";
> +in
> +appimageTools.wrapType1 {

Weird that it didn't work for you, it points to the same since [2020](https://github.com/NixOS/nixpkgs/commit/49e7871196ea43f6b8b6c81801f632f57ab892de). I'm not sure why the documentation you linked is that outdated, but the current version of that says [the two were unified](https://github.com/NixOS/nixpkgs/blob/master/doc/build-helpers/images/appimagetools.section.md#wrapping-ssec-pkgs-appimagetools-wrapping).
