From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] halo: init at 2.15.1
Date: Wed, 08 May 2024 17:52:21 +0000
Message-ID: <310156.rc1594421127@nixpkgs.nixlore.dev>
In-Reply-To: <310156.patch.9c91790c187b@nixpkgs.nixlore.dev>
References: <310156@nixpkgs.nixlore.dev> <310156.patch.9c91790c187b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310156#discussion_r1594421127
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/halo/package.nix b/pkgs/by-name/ha/halo/package.nix
> @@ -0,0 +1,63 @@
> +{ pkgs
> +, lib
> +, stdenv
> +, fetchurl
> +, makeWrapper
> +, temurin-jre-bin
> +, ...
> +}:

```suggestion
{ lib
, stdenv
, fetchurl
, makeWrapper
, temurin-jre-bin
, rsync
}:
```
