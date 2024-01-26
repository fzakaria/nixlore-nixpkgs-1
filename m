From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Insomnium: 0.2.3-a init.
Date: Fri, 26 Jan 2024 09:23:39 +0000
Message-ID: <283701.rc1467404396@nixpkgs.nixlore.dev>
In-Reply-To: <283701.patch.5496ac33a51e@nixpkgs.nixlore.dev>
References: <283701@nixpkgs.nixlore.dev> <283701.patch.5496ac33a51e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283701#discussion_r1467404396
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/insomnium/default.nix b/pkgs/development/web/insomnium/default.nix
> @@ -0,0 +1,80 @@
> +{ pkgs, stdenv, lib, makeDesktopItem, makeWrapper, fetchurl, appimageTools
> +, undmg, ... }:

```suggestion
{ pkgs, stdenv, lib, makeDesktopItem, makeWrapper, fetchurl, appimageTools
, undmg }:
```

Could you also drop `pkgs` here to make the dependencies more explicit? You can add `mesa` if it has been used as `pkgs.mesa` before.
