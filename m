From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyfa: init at 2.60.1
Date: Tue, 15 Oct 2024 20:08:37 +0000
Message-ID: <314934.rc1801843658@nixpkgs.nixlore.dev>
In-Reply-To: <314934.patch.65c965f047b6@nixpkgs.nixlore.dev>
References: <314934@nixpkgs.nixlore.dev> <314934.patch.65c965f047b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314934#discussion_r1801843658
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

Very minor nit, feel free to ignore. Today both `wrapType1` and `wrapType2` do the exact same thing, `wrapType1` is only kept for backwards compatibility.
```suggestion
appimageTools.wrapType2 {
```
