From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinyfugue: darwin support
Date: Thu, 27 Jun 2024 11:01:16 +0000
Message-ID: <321724.rc1656936387@nixpkgs.nixlore.dev>
In-Reply-To: <321724.patch.78f5dc4e7a40@nixpkgs.nixlore.dev>
References: <321724@nixpkgs.nixlore.dev> <321724.patch.78f5dc4e7a40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321724#discussion_r1656936387
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/tinyfugue/default.nix b/pkgs/games/tinyfugue/default.nix
> @@ -1,6 +1,11 @@
> [...]
> -, sslSupport ? true
> +{
> +  lib,
> +  stdenv,
> +  fetchurl,
> +  ncurses,
> +  zlib,
> +  openssl ? null,

```suggestion
  openssl,
```
that package always exists
